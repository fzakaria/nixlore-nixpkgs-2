From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exportarr: switch category
Date: Tue, 06 Sep 2022 12:03:57 +0000
Message-ID: <189983.rc963618003@nixpkgs.nixlore.dev>
In-Reply-To: <189983.patch.acd6ceaf096d@nixpkgs.nixlore.dev>
References: <189983@nixpkgs.nixlore.dev> <189983.patch.acd6ceaf096d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189983#discussion_r963618003
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/exportarr/default.nix b/pkgs/servers/monitoring/prometheus/exportarr/default.nix
> @@ -12,22 +12,22 @@ buildGoModule rec {
>      owner = "onedr0p";
>      repo = "exportarr";
>      rev = "v${version}";
> -    hash = "sha256-KTuOhyBFS6fgA9N70vq+5fJIGVsgEZ7Uxls8efqLuII=";
> +    sha256 = "sha256-KTuOhyBFS6fgA9N70vq+5fJIGVsgEZ7Uxls8efqLuII=";

```suggestion
    hash = "sha256-KTuOhyBFS6fgA9N70vq+5fJIGVsgEZ7Uxls8efqLuII=";
```

No reason to change the attribute name, when you're putting in an SRI hash anyway.

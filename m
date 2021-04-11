From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 11 Apr 2021 14:58:08 +0000
Message-ID: <119132.rc611201025@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611201025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/cldrLocales.nix b/pkgs/servers/mobilizon/cldrLocales.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "elixir-cldr";
> +    repo = "cldr";
> +    rev = "v${version}";
> +    sha256 = "0a1rmqzps4jkqdk2p728c2w417im1cmw68v15pqh9fh22gnafl8n";
> +  };
> +
> +  phases = [ "installPhase" ];

```suggestion
```

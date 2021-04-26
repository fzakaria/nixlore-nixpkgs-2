From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libutp: init at unstable-2018-05-15
Date: Mon, 26 Apr 2021 09:47:19 +0000
Message-ID: <120512.rc620140579@nixpkgs.nixlore.dev>
In-Reply-To: <120512.patch.a5ff7eed5477@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev> <120512.patch.a5ff7eed5477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512#discussion_r620140579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "libutp";
> +  version = "unstable-2018-05-15";
> +
> +  src = fetchFromGitHub {
> +    owner = "bittorrent";
> +    repo = pname;
> +    rev = "2b364cbb0650bdab64a5de2abb4518f9f228ec44";
> +    sha256 = "0z94v27c4aki4giq7551g1gnycxvi2inm2rfjmzqkc34w0n9kyqa";

```suggestion
    sha256 = "0yaiqksimnhwh14kmsq4kcyq6662b4ask36ni6p5n14dbyq1h2s6";
```

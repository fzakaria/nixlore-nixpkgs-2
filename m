From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Tue, 01 Jun 2021 13:28:18 +0000
Message-ID: <123287.rc643102777@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.090000c06422@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.090000c06422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643102777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/durden/default.nix b/pkgs/desktops/durden/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +, arcan
> +, xarcan
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "durden";
> +
> +  version = "0.6.1";

```suggestion
  pname = "durden";
  version = "0.6.1";
```

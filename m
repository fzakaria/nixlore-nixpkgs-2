From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Tue, 01 Jun 2021 13:32:29 +0000
Message-ID: <123287.rc643106515@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.2c792998df1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643106515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xarcan/default.nix b/pkgs/servers/x11/xarcan/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, ninja
> +, libX11
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xarcan";
> +
> +  version = "0.6.0+unstable=2021-05-27";

```suggestion
  pname = "xarcan";
  version = "unstable-2021-05-27";
```

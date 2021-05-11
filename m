From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Quick patches
Date: Tue, 11 May 2021 15:24:14 +0000
Message-ID: <122578.rc630280136@nixpkgs.nixlore.dev>
In-Reply-To: <122578.patch.67a2f545cab1@nixpkgs.nixlore.dev>
References: <122578@nixpkgs.nixlore.dev> <122578.patch.67a2f545cab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122578#discussion_r630280136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/eterm/default.nix b/pkgs/applications/terminal-emulators/eterm/default.nix
> @@ -1,24 +1,41 @@
> [...]
> +, pkg-config
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "eterm";
> -  version = "0.9.6";
> -  srcName = "Eterm-${version}";
> +  version = "0.9.6-unstable=2020-03-03";

```suggestion
  version = "unstable=2020-03-03";
```

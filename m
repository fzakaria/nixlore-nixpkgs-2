From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notepadqq: 1.4.8 -> 2.0.0-beta
Date: Sun, 20 Nov 2022 22:35:59 +0000
Message-ID: <202075.rc1027365562@nixpkgs.nixlore.dev>
In-Reply-To: <202075.patch.6227c6172b0a@nixpkgs.nixlore.dev>
References: <202075@nixpkgs.nixlore.dev> <202075.patch.6227c6172b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202075#discussion_r1027365562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
> @@ -1,22 +1,41 @@
> [...]
> +, qtwebsockets
> +}:
>  
>  mkDerivation rec {
>    pname = "notepadqq";
> -  version = "1.4.8";
> +  # shipping a beta build as there's no proper release which supports
> +  # qtwebengine

```suggestion
  # shipping a beta build as there's no proper release which supports qtwebengine
```

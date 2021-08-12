From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc: replace name with pname&version
Date: Thu, 12 Aug 2021 21:33:54 +0000
Message-ID: <133674.rc688100225@nixpkgs.nixlore.dev>
In-Reply-To: <133674.patch.5937fc0f8c4c@nixpkgs.nixlore.dev>
References: <133674@nixpkgs.nixlore.dev> <133674.patch.5937fc0f8c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133674#discussion_r688100225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/xss-lock/default.nix b/pkgs/misc/screensavers/xss-lock/default.nix
> @@ -2,7 +2,8 @@
>  , libXau, libXdmcp, xcbutil }:
>  
>  stdenv.mkDerivation {
> -  name = "xss-lock-git-2018-05-31";
> +  pname = "xss-lock-git";
> +  version = "2018-05-31";

```suggestion
  pname = "xss-lock";
  version = "unstable-2018-05-31";
```

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: 3.6 -> 3.7 and other stuff
Date: Sun, 09 Oct 2022 15:22:35 +0000
Message-ID: <195239.rc990802080@nixpkgs.nixlore.dev>
In-Reply-To: <195239.patch.cea0c62688fb@nixpkgs.nixlore.dev>
References: <195239@nixpkgs.nixlore.dev> <195239.patch.cea0c62688fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195239#discussion_r990802080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -1,56 +1,63 @@
> [...]
>        pname = "weechat";
>  
>        hardeningEnable = [ "pie" ];
>  
>        src = fetchurl {
>          url = "https://weechat.org/files/src/weechat-${version}.tar.bz2";
> -        sha256 = "sha256-GkYN/Y4LQQr7GdSDu0ucXXM9wWPAqKD1txJXkOhJMDc=";
> +        sha256 = "sha256-n5kvC//h85c4IvkrCVTz+F0DcCC5rdRkvj8W3fUPXI8=";

```suggestion
        hash = "sha256-n5kvC//h85c4IvkrCVTz+F0DcCC5rdRkvj8W3fUPXI8=";
```

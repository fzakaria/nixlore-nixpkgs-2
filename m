From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xfce: update src to use new git repository
Date: Sun, 27 Dec 2020 18:12:01 +0000
Message-ID: <107742.rc549147667@nixpkgs.nixlore.dev>
In-Reply-To: <107742.patch.237ea07b9b32@nixpkgs.nixlore.dev>
References: <107742@nixpkgs.nixlore.dev> <107742.patch.237ea07b9b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107742#discussion_r549147667
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-namebar-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-namebar-plugin.nix
> @@ -2,13 +2,13 @@
> [...]
>    rev = "07a23b3";
> -  name = "xfce4-namebar-plugin-${ver}";
>  
>    src = fetchFromGitHub {
>      owner = "TiZ-EX1";
> -    repo = "xfce4-namebar-plugin";
> +    repo = pname;
>      rev = rev;

```suggestion
    rev = "v${version}";
```

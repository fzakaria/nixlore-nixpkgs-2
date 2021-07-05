From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 05 Jul 2021 00:33:40 +0000
Message-ID: <119719.rc663579051@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.3860ea7bb073@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.3860ea7bb073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663579051
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/seafile-shared/default.nix b/pkgs/misc/seafile-shared/default.nix
> @@ -55,8 +55,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://github.com/haiwen/seafile";
>      description = "Shared components of Seafile: seafile-daemon, libseafile, libseafile python bindings, manuals, and icons";
> -    license = licenses.gpl3;
> +    license = licenses.gpl2Plus;
>      platforms = platforms.linux;
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ greizgh ];

```suggestion
    maintainers = with maintainers; [ greizgh schmittlauch ];
```

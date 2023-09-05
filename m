From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: fix image data mime type detection
Date: Tue, 05 Sep 2023 14:14:52 +0000
Message-ID: <251474.rc1315966175@nixpkgs.nixlore.dev>
In-Reply-To: <251474.patch.61ead5b89000@nixpkgs.nixlore.dev>
References: <251474@nixpkgs.nixlore.dev> <251474.patch.61ead5b89000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251474#discussion_r1315966175
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -21,18 +23,24 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
>    meta = with lib; {
>      homepage = "https://github.com/bugaevc/wl-clipboard";
>      description = "Command-line copy/paste utilities for Wayland";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ dywedir ];
> +    maintainers = with maintainers; [ dywedir kashw2];

```suggestion
    maintainers = with maintainers; [ dywedir kashw2 ];
```

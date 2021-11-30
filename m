From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: add pipewire gst plugins to GST_PLUGIN_PATH
Date: Tue, 30 Nov 2021 20:40:44 +0000
Message-ID: <145051.rc759643233@nixpkgs.nixlore.dev>
In-Reply-To: <145051.patch.45db1b5f38d0@nixpkgs.nixlore.dev>
References: <145051@nixpkgs.nixlore.dev> <145051.patch.45db1b5f38d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145051#discussion_r759643233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -47,12 +50,22 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
>  
>    meta = with lib; {
>      description = "Use your tablet as graphic tablet/touch screen on your computer";
>      homepage = "https://github.com/H-M-H/Weylus";
>      license = with licenses; [ agpl3Only ];
>      maintainers = with maintainers; [ legendofmiracles ];
> +    platforms = with platforms; [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
```

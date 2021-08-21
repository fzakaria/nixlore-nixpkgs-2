From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Sat, 21 Aug 2021 18:53:39 +0000
Message-ID: <134605.rc693388569@nixpkgs.nixlore.dev>
In-Reply-To: <134605.patch.ba16639fa7e4@nixpkgs.nixlore.dev>
References: <134605@nixpkgs.nixlore.dev> <134605.patch.ba16639fa7e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605#discussion_r693388569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
> @@ -24,9 +26,10 @@ mkDerivation rec {
>    buildInputs = [ qtbase qtserialport ];
>  
>    meta = with lib; {
> -    description = "GRBL controller application with G-Code visualizer written in Qt";
> +    description =
> +      "GRBL controller application with G-Code visualizer written in Qt";

```suggestion
    description = "GRBL controller application with G-Code visualizer written in Qt";
```

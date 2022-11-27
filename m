From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esptool: 3.3.1 -> 4.4
Date: Sun, 27 Nov 2022 21:05:37 +0000
Message-ID: <173431.rc1033009578@nixpkgs.nixlore.dev>
In-Reply-To: <173431.rc1033005538@nixpkgs.nixlore.dev>
References: <173431@nixpkgs.nixlore.dev> <173431.rc1033005538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173431#discussion_r1033009578
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esptool/3.nix b/pkgs/tools/misc/esptool/3.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "ESP8266 and ESP32 serial bootloader utility";
> +    homepage = "https://github.com/espressif/esptool";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ ];

I can take it for as long as esphome needs it.

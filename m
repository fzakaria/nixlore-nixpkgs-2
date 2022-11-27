From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esptool: 3.3.1 -> 4.4
Date: Sun, 27 Nov 2022 20:30:27 +0000
Message-ID: <173431.rc1033005538@nixpkgs.nixlore.dev>
In-Reply-To: <173431.patch.df6b943ad047@nixpkgs.nixlore.dev>
References: <173431@nixpkgs.nixlore.dev> <173431.patch.df6b943ad047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173431#discussion_r1033005538
X-GitHub-Login: dotlambda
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

@mweinelt? @yorickvP?

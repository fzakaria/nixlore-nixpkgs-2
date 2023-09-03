From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-hl2260d: init at 3.2.0-1
Date: Sun, 03 Sep 2023 21:53:05 +0000
Message-ID: <241283.rc1314321834@nixpkgs.nixlore.dev>
In-Reply-To: <241283.patch.91281e7f6b8a@nixpkgs.nixlore.dev>
References: <241283@nixpkgs.nixlore.dev> <241283.patch.91281e7f6b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241283#discussion_r1314321834
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hl2260d/default.nix b/pkgs/misc/cups/drivers/hl2260d/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    homepage = "http://www.brother.com/";
> +    description = "Brother HL-2260D printer driver";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    platforms = platforms.linux;

I think this is too broad. `platforms = [ "x86_64-linux" "i686-linux" ];` may be more appropriate.

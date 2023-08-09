From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teavpn2: init at unstable-2023-07-25
Date: Wed, 09 Aug 2023 08:54:25 +0000
Message-ID: <247271.rc1288168538@nixpkgs.nixlore.dev>
In-Reply-To: <247271.rc1288147774@nixpkgs.nixlore.dev>
References: <247271@nixpkgs.nixlore.dev> <247271.rc1288147774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247271#discussion_r1288168538
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/teavpn2/default.nix b/pkgs/tools/networking/teavpn2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An open source VPN Software";
> +    homepage = "https://github.com/TeaInside/teavpn2";
> +    license = licenses.gpl2Plus;
> +    mainProgram = "teavpn2";
> +    maintainers = with maintainers; [ ludovicopiero ];
> +    platforms = [ "x86_64-linux" ];

Oh yeah, the creator of the package just confirmed that it works on any x86 family. So, should I use platforms.linux here?

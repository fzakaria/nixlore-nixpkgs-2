From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Thu, 07 Oct 2021 06:21:58 +0000
Message-ID: <128592.rc723878563@nixpkgs.nixlore.dev>
In-Reply-To: <128592.rc723821359@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.rc723821359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r723878563
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.coreboot.org";
> +    description = "coreboot toolchain";
> +    license = with licenses; [ bsd2 bsd3 gpl2 lgpl2Plus gpl3Plus ];
> +    maintainers = with maintainers; [ felixsinger ];
> +    platforms = platforms.linux;

Huh? Where is it fetching prebuilt binaries?

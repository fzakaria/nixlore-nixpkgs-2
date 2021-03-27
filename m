From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Sat, 27 Mar 2021 07:02:36 +0000
Message-ID: <116292.rc602681689@nixpkgs.nixlore.dev>
In-Reply-To: <116292.rc602638407@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev> <116292.rc602638407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#discussion_r602681689
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "The newest Realtek rtlwifi codes";
> +    homepage = "https://github.com/lwfinger/rtw88";
> +    license = licenses.gpl2;

It's dual licensed: BSD 3 & GPL 2.0 only

source: https://github.com/lwfinger/rtw88/blob/d4fd1ae72e306a9ca0a873c25937b639da54158b/rtw8821ce.c#L1

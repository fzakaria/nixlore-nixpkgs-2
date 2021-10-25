From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-gui: build new official client
Date: Mon, 25 Oct 2021 17:08:43 +0000
Message-ID: <142637.rc735799450@nixpkgs.nixlore.dev>
In-Reply-To: <142637.patch.352785051db9@nixpkgs.nixlore.dev>
References: <142637@nixpkgs.nixlore.dev> <142637.patch.352785051db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142637#discussion_r735799450
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -1,90 +1,54 @@
> [...]
> +  # Project has a dummy test
>    doCheck = false;
>  
>    meta = with lib; {
>      description = "Linux GUI for ProtonVPN, written in Python";
> -    homepage = "https://github.com/ProtonVPN/linux-gui";
> -    maintainers = with maintainers; [ offline ];
> +    homepage = "https://github.com/ProtonVPN/linux-app";

Does it make sense to leave the old version around for a while? I'm not familiar with ProtonVPN and would like to hear from @offlinehacker.

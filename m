From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Fri, 17 Feb 2023 18:13:56 +0000
Message-ID: <199294.rc1110171372@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1110127417@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1110127417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1110171372
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://davidotek.github.io/protonup-qt/";
> +    description = "Install and manage Proton-GE and Luxtorpeda for Steam and Wine-GE for Lutris with this graphical user interface.";
> +    license = licenses.gpl3;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "protonup-qt";
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ quasigod-io ];

I had updated my name in the maintainer list since I created this pr and never updated, mb. Creating new PR now.

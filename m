From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: Add support for aarch64-linux
Date: Mon, 13 Mar 2023 12:34:43 +0000
Message-ID: <220829.rc1133868869@nixpkgs.nixlore.dev>
In-Reply-To: <220829.rc1133803912@nixpkgs.nixlore.dev>
References: <220829@nixpkgs.nixlore.dev> <220829.rc1133803912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220829#discussion_r1133868869
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -106,6 +114,6 @@ in stdenv.mkDerivation rec {
> [...]
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      maintainers = with maintainers; [ otwieracz badmutex ];
> -    platforms   = [ "x86_64-linux" ];
> -  };
> -}
> +    platforms   = [ "x86_64-linux" "aarch64-linux" ];
> +    };
> +  }

Sorry, got a bit messy because I forgot to disable .nix autoformatting and had to recover from a full tidy 🤕

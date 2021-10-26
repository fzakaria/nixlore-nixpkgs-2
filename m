From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: init at 4.4.5
Date: Tue, 26 Oct 2021 13:22:39 +0000
Message-ID: <142885.rc736534529@nixpkgs.nixlore.dev>
In-Reply-To: <142885.rc736338795@nixpkgs.nixlore.dev>
References: <142885@nixpkgs.nixlore.dev> <142885.rc736338795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142885#discussion_r736534529
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    mv usr $out
> +    mv opt $out
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''

Ok, just moved the content of the `postFixup` to the `installPhase`

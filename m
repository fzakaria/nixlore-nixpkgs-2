From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koodo-reader: init at 1.6.6
Date: Sun, 21 Apr 2024 18:20:36 +0000
Message-ID: <259840.rc1573875972@nixpkgs.nixlore.dev>
In-Reply-To: <259840.rc1573847407@nixpkgs.nixlore.dev>
References: <259840@nixpkgs.nixlore.dev> <259840.rc1573847407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259840#discussion_r1573875972
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koodo-reader/package.nix b/pkgs/by-name/ko/koodo-reader/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 assets/icons/256x256.png $out/share/icons/hicolor/256x256/apps/${pname}.png

Yeah, sorry about that, this PR is pretty old.
I'll clean up everything I can.

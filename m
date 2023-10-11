From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Wed, 11 Oct 2023 10:51:27 +0000
Message-ID: <251795.rc1354702769@nixpkgs.nixlore.dev>
In-Reply-To: <251795.rc1348786313@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev> <251795.rc1348786313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#discussion_r1354702769
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vinegar/default.nix b/pkgs/games/vinegar/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    buildPhase = ''
> +      runHook preBuild
> +      make $makeFlags
> +      runHook postBuild
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall

Sure :)

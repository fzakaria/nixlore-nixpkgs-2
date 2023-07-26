From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] zenroom: init at 3.5.0
Date: Wed, 26 Jul 2023 09:01:16 +0000
Message-ID: <238578.rc1274615258@nixpkgs.nixlore.dev>
In-Reply-To: <238578.patch.b95a6993f276@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev> <238578.patch.b95a6993f276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578#discussion_r1274615258
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/zenroom/default.nix b/pkgs/development/interpreters/zenroom/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      It can authenticate, authorize access and execute human-readable
> +      smart contracts for blockchains, databases and much more.
> +      It helps to develop cryptography keeping it simple, understandable and
> +      maintainable.
> +    '';
> +    license = licenses.agpl3Plus;
> +    maintainers = with maintainers; [ jacksmithinsulander ];
> +    mainProgram = finalAttrs.pname;

I don't think this is needed.

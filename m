From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: init at 221102-905925b4d
Date: Sat, 19 Nov 2022 12:19:41 +0000
Message-ID: <199674.rc1027083225@nixpkgs.nixlore.dev>
In-Reply-To: <199674.rc1027007332@nixpkgs.nixlore.dev>
References: <199674@nixpkgs.nixlore.dev> <199674.rc1027007332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199674#discussion_r1027083225
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    ln -s ${nasnet}/nasnet ${assets_path}
> +    ln -s ${nsfw}/nsfw ${assets_path}
> +    ln -s ${facenet}/facenet ${assets_path}
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.photoprism = nixosTests.photoprism;

Oh, you are correct. Guess this is a leftover from the previous PRs with an attached nixos module.

Thanks you! I'll fix that :)

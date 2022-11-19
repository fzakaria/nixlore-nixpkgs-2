From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: init at 221102-905925b4d
Date: Sat, 19 Nov 2022 01:40:02 +0000
Message-ID: <199674.rc1027007332@nixpkgs.nixlore.dev>
In-Reply-To: <199674.patch.106a616eaefe@nixpkgs.nixlore.dev>
References: <199674@nixpkgs.nixlore.dev> <199674.patch.106a616eaefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199674#discussion_r1027007332
X-GitHub-Login: andir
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

I think you forgot to add this test.

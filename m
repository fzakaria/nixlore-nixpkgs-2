From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Wed, 28 Jun 2023 04:42:25 +0000
Message-ID: <235798.rc1244664349@nixpkgs.nixlore.dev>
In-Reply-To: <235798.rc1235976961@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.rc1235976961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1244664349
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidic/default.nix b/pkgs/development/python-modules/unidic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests tqdm wasabi plac platformdirs ];
> +
> +  nativeBuildInputs = [ cython mecab setuptools-scm ];
> +
> +  pythonImportsCheck = [ "unidic" ];
> +
> +  patches = [ ./download.patch ];

Sorry for the late reply. The purpose of the patch is as @Laurent2916 described above.
I found out that there is a way for users to download their own dictionaries and use them in scripts, so the current patch looks fine to me now.

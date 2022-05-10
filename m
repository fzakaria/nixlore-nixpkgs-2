From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.name-that-hash: init at 1.10
Date: Tue, 10 May 2022 07:28:43 +0000
Message-ID: <172296.rc868907031@nixpkgs.nixlore.dev>
In-Reply-To: <172296.patch.db30191b78bb@nixpkgs.nixlore.dev>
References: <172296@nixpkgs.nixlore.dev> <172296.patch.db30191b78bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172296#discussion_r868907031
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/name-that-hash/default.nix b/pkgs/development/python-modules/name-that-hash/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    click
> +    rich
> +  ];
> +
> +  meta = with lib; {
> +    description = "Don't know what type of hash it is? Name That Hash will name that hash type! Identify MD5, SHA256 and 300+ other hashes.";
> +    homepage = "https://github.com/HashPals/Name-That-Hash";
> +    license = with licenses; [ gpl3Only ];

Seems that the license is actually gpl3Plus.

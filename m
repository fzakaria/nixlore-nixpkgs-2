From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Tue, 04 Jul 2023 21:02:49 +0000
Message-ID: <232557.rc1252357893@nixpkgs.nixlore.dev>
In-Reply-To: <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1252357893
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  pythonImportChecks = [ "hikari" ];
> +
> +  disabled = pythonOlder "3.7";
> +
> +  postPatch = ''
> +    # hikari wants a Git commit hash.

At least for me the comment is just describing what the postPatch is doing, whilst not giving any additional content. I personally would remove that, but if it helps people i am also okay in keeping that.

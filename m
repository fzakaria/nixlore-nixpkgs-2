From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.leb128: init at 1.0.4
Date: Thu, 22 Jul 2021 10:08:22 +0000
Message-ID: <131012.rc674665487@nixpkgs.nixlore.dev>
In-Reply-To: <131012.patch.31461fd4c588@nixpkgs.nixlore.dev>
References: <131012@nixpkgs.nixlore.dev> <131012.patch.31461fd4c588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131012#discussion_r674665487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leb128/default.nix b/pkgs/development/python-modules/leb128/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "mohanson";
> +    repo = "leb128";
> +    # repo lacks proper version tags
> +    rev = "bffcb77";
> +    sha256 = "1gbc7gag7g8g63aw05aj7q26r84cy9f5a9bs2f4qsflk2n3c1fly";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];

Please add a pythonImportsCheck.

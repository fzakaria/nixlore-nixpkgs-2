From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-simple-hooks: init at 0.1.5
Date: Sat, 01 Apr 2023 18:49:03 +0000
Message-ID: <222899.rc1155155453@nixpkgs.nixlore.dev>
In-Reply-To: <222899.rc1155033819@nixpkgs.nixlore.dev>
References: <222899@nixpkgs.nixlore.dev> <222899.rc1155033819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222899#discussion_r1155155453
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-hooks/default.nix b/pkgs/development/python-modules/mkdocs-simple-hooks/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pytestFlagsArray = [ "tests.py" ];
> +
> +  # disable failing tests
> +  disabledTests = [
> +    "test_no_hooks_defined"
> +    "test_no_attribute"
> +  ];
> +

Sorry, I can't add this because it doesn't work. This hook is not meant to be imported. On other distros it doesn't work  either.

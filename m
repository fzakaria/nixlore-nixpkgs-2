From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-freezegun: init at 1.1.6
Date: Tue, 18 Jan 2022 22:19:13 +0000
Message-ID: <155422.rc787196581@nixpkgs.nixlore.dev>
In-Reply-To: <155422.rc786330037@nixpkgs.nixlore.dev>
References: <155422@nixpkgs.nixlore.dev> <155422.rc786330037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155422#discussion_r787196581
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-freezegun/default.nix b/pkgs/development/python-modules/types-freezegun/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0kxiv0yjbbvp1zx694ir149b26kjzvb6600fh397v32b8jvs8w2w";
> +  };
> +
> +  # Module doesn't have tests
> +  doCheck = false;

In the past were those tests not for the stubs itself. I guess that I should have another look.

Yes, `pythonImportsCheck` was missing. Is addressed by #155528.

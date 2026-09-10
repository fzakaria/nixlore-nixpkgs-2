From: "nankeen" <nankeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyinfra: 3.9.2 -> 3.10.0, add pyinfra-testing
Date: Thu, 10 Sep 2026 19:58:13 +0000
Message-ID: <549338.rc3982969665@nixpkgs.nixlore.dev>
In-Reply-To: <549338.rc3979687225@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev> <549338.rc3979687225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338#discussion_r3982969665
X-GitHub-Login: nankeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260910195813.45laTSPLdtk6b-I6biL7QjaSpSGI7lCMtbxnawuSxXk@z>

> diff --git a/pkgs/development/python-modules/pyinfra-testing/default.nix b/pkgs/development/python-modules/pyinfra-testing/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dependencies = [
> +    freezegun
> +    pyyaml
> +  ];
> +
> +  pythonImportsCheck = [ "pyinfra_testing" ];
> +
> +  # upstream ships no tests in the sdist; its test suite would also need pyinfra itself

Re-ordered the commits

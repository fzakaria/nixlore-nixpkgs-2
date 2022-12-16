From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.25.76 -> 1.27.38
Date: Fri, 16 Dec 2022 22:04:56 +0000
Message-ID: <205384.rc1051197662@nixpkgs.nixlore.dev>
In-Reply-To: <205384.patch.781c993a8ae7@nixpkgs.nixlore.dev>
References: <205384@nixpkgs.nixlore.dev> <205384.patch.781c993a8ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205384#discussion_r1051197662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -4,47 +4,40 @@
> [...]
> -    sed -i 's/action.assert_called_once()/self.assertEqual(action.call_count, 1)/' \
> -      tests/unit/resources/test_factory.py
> -    nosetests -d tests/unit --verbose
> -    runHook postCheck
> -  '';
> -
> -  # Network access
> +  # boto3 Pypi package has no tests.

Can we fetch from github instead?

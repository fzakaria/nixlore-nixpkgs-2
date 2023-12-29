From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.csv2md: init at 1.1.1
Date: Fri, 29 Dec 2023 09:35:31 +0000
Message-ID: <236913.rc1438116067@nixpkgs.nixlore.dev>
In-Reply-To: <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
References: <236913@nixpkgs.nixlore.dev> <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236913#discussion_r1438116067
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "lzakharov";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-fyXM88hawO6Q9pwMgVtjXaPVEaP36TOmoYL0c7RFDZ4=";
> +  };
> +

Could you please enable tests with `pythonImportsCheck` and `pytestCheckHook`?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages

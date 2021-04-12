From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pywemo: init at 0.6.4
Date: Mon, 12 Apr 2021 01:18:28 +0000
Message-ID: <116256.rc611277376@nixpkgs.nixlore.dev>
In-Reply-To: <116256.patch.305c7e609ccc@nixpkgs.nixlore.dev>
References: <116256@nixpkgs.nixlore.dev> <116256.patch.305c7e609ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116256#discussion_r611277376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywemo/default.nix b/pkgs/development/python-modules/pywemo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  checkInputs = [
> +    pytest-vcr
> +    pytestCheckHook
> +  ];
> +
> +  postPatch = ''
> +    # Only needed till pytest-6.2.2 is available in master

6.2.2 is now in master.

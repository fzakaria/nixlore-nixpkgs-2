From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.testcontainers: init at 3.5.0
Date: Sat, 16 Jul 2022 22:07:57 +0000
Message-ID: <181584.rc922725818@nixpkgs.nixlore.dev>
In-Reply-To: <181584.patch.4f3f9c5b02df@nixpkgs.nixlore.dev>
References: <181584@nixpkgs.nixlore.dev> <181584.patch.4f3f9c5b02df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181584#discussion_r922725818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "testcontainers"
> +  ];
> +
> +  meta = with lib; {
> +    longDescription = ''

longDescription should always be accompanied by description.

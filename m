From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mechanicalsoup: 1.0.0 -> 1.1.0
Date: Sun, 30 May 2021 17:17:01 +0000
Message-ID: <124978.rc642104324@nixpkgs.nixlore.dev>
In-Reply-To: <124978.patch.794d93115634@nixpkgs.nixlore.dev>
References: <124978@nixpkgs.nixlore.dev> <124978.patch.794d93115634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124978#discussion_r642104324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mechanicalsoup/default.nix b/pkgs/development/python-modules/mechanicalsoup/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  pythonImportsCheck = [ "mechanicalsoup" ];
> +
> +  meta = with lib; {
> +    description = "A Python library for automating interaction with websites";
> +    homepage = "https://github.com/hickford/MechanicalSoup";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.jgillich ];

Maybe add yourself as a maintainer?

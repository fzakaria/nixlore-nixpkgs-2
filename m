From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notus-scanner: init at unstable-2021-09-05
Date: Thu, 09 Sep 2021 08:28:33 +0000
Message-ID: <137136.rc705106972@nixpkgs.nixlore.dev>
In-Reply-To: <137136.patch.b51ce7410659@nixpkgs.nixlore.dev>
References: <137136@nixpkgs.nixlore.dev> <137136.patch.b51ce7410659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137136#discussion_r705106972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notus-scanner/default.nix b/pkgs/development/python-modules/notus-scanner/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "greenbone";
> +    repo = pname;
> +    rev = "049f9a5e6439e4e5113e3b8f30b25ead12d42a56";
> +    sha256 = "1fjxyn8wg2kf6xy3pbh7d7yn20dk529p03xpqyz7s40n9nsxhnza";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

Why not poetry-core?

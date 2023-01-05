From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] map-machine: init at unstable-2022-10-26
Date: Thu, 05 Jan 2023 13:35:31 +0000
Message-ID: <198459.rc1062479967@nixpkgs.nixlore.dev>
In-Reply-To: <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev> <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459#discussion_r1062479967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/map-machine/default.nix b/pkgs/tools/graphics/map-machine/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "enzet";
> +    repo = pname;
> +    rev = "dcf3ffa00902d7812dd581c959e97d8d33f3a78d";
> +    sha512 = "sha512-VtdsI6ATIWoksLzUQGEVlcIjQ9ADrBQwfmUPPHI/DHRcC8yKKiiiKuSxF5mOphKIyWVCL065iMdnzRCccI8QLg==";
> +  };
> +
> +  doCheck = false; # Checks require moire, which is not available

Would it be hard to package? https://pypi.org/project/moire/

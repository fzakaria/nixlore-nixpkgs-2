From: "kannibalox" <kannibalox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Wed, 29 Mar 2023 12:46:16 +0000
Message-ID: <223712.rc1151889266@nixpkgs.nixlore.dev>
In-Reply-To: <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev> <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#discussion_r1151889266
X-GitHub-Login: kannibalox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/pyrosimple/default.nix b/pkgs/applications/networking/p2p/pyrosimple/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests = testers.testVersion { package = pyrosimple; };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://kannibalox.github.io/pyrosimple/";
> +    description = "A rTorrent client and Python 3 fork of the pyrocore tools";
> +    license = licenses.gpl2;

Minor quibble: the license is GPLv3.

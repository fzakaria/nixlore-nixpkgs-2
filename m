From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagsuite: init at 1.80
Date: Tue, 30 Aug 2022 20:19:49 +0000
Message-ID: <188718.rc958893794@nixpkgs.nixlore.dev>
In-Reply-To: <188718.rc958869477@nixpkgs.nixlore.dev>
References: <188718@nixpkgs.nixlore.dev> <188718.rc958869477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188718#discussion_r958893794
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pagsuite/default.nix b/pkgs/applications/science/math/pagsuite/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    gmp
> +    scalp
> +  ];
> +
> +  enableParallelBuilding = false;
> +
> +  meta = with lib; {

I see, `You can use and/or modify it for research purposes (please ask for push access to make it accessable!), for commercial use, please ask for a license.` and nothing more. OK, let's keep default.

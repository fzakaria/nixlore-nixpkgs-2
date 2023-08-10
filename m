From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Thu, 10 Aug 2023 15:42:08 +0000
Message-ID: <244532.rc1290335328@nixpkgs.nixlore.dev>
In-Reply-To: <244532.patch.d777a5bd0422@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.patch.d777a5bd0422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1290335328
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -26,6 +26,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      sed -i 's/sp.random/np.random/g' src/osqp/tests/*.py
> +    sed -i 's/np.int)/int)/g' src/osqp/*.py

Let's update to the next version to avoid the patch.
https://github.com/osqp/osqp-python/issues/104

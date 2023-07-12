From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Wed, 12 Jul 2023 02:11:10 +0000
Message-ID: <242952.rc1260477450@nixpkgs.nixlore.dev>
In-Reply-To: <242952.patch.bb4172634d35@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.patch.bb4172634d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1260477450
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prophet/default.nix b/pkgs/development/python-modules/prophet/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  preCheck = ''
> +    # the generated stan_model directory only exists in build/lib*
> +      cd build/lib*
> +  '';
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {

Would you please add the changelog to the meta?

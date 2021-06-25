From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libint: init at 2.6.0
Date: Fri, 25 Jun 2021 17:03:56 +0000
Message-ID: <128083.rc658913069@nixpkgs.nixlore.dev>
In-Reply-To: <128083.patch.0c189519c484@nixpkgs.nixlore.dev>
References: <128083@nixpkgs.nixlore.dev> <128083.patch.0c189519c484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128083#discussion_r658913069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Library for the evaluation of molecular integrals of many-body operators over Gaussian functions";
> +    homepage = "https://github.com/evaleev/libint";
> +    license = with licenses; [ lgpl3Only gpl3Only ];
> +    maintainers = [ maintainers.markuskowa ];
> +    platforms = platforms.linux;
> +    timeout = 3 * 3600; # Long build time, not parallelized.

Can we only set this when hydra really times out or are you absolutely sure about this?

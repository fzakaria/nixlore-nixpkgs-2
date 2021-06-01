From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvapich: init at 2.3.6
Date: Tue, 01 Jun 2021 18:21:31 +0000
Message-ID: <125267.rc643380588@nixpkgs.nixlore.dev>
In-Reply-To: <125267.patch.3ecfccd223b1@nixpkgs.nixlore.dev>
References: <125267@nixpkgs.nixlore.dev> <125267.patch.3ecfccd223b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125267#discussion_r643380588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mvapich/default.nix b/pkgs/development/libraries/mvapich/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    description = "MPI-3.1 implementation optimized for Infiband transport";
> +    homepage = "http://mvapich.cse.ohio-state.edu";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.markuskowa ];
> +    platforms = platforms.linux;
> +  };
> +}
> +

One final new line to much.

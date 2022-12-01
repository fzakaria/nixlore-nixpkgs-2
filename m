From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotrue{,-supabase}: init
Date: Thu, 01 Dec 2022 12:02:32 +0000
Message-ID: <203676.rc1037027568@nixpkgs.nixlore.dev>
In-Reply-To: <203676.patch.d28784e5d3db@nixpkgs.nixlore.dev>
References: <203676@nixpkgs.nixlore.dev> <203676.patch.d28784e5d3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203676#discussion_r1037027568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gotrue/default.nix b/pkgs/tools/security/gotrue/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  # integration tests require network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/netlify/gotrue";
> +    description = "An SWT based API for managing users and issuing SWT tokens";

Normally we would swap those two

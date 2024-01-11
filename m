From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitw: init at unstable-2023-04-08
Date: Thu, 11 Jan 2024 16:48:14 +0000
Message-ID: <243544.rc1449135079@nixpkgs.nixlore.dev>
In-Reply-To: <243544.patch.96501ff13977@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev> <243544.patch.96501ff13977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544#discussion_r1449135079
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitw/default.nix b/pkgs/tools/security/bitw/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  passthru.tests = [ nixosTests.vaultwarden ];
> +  meta = with lib; {
> +    homepage = "https://github.com/mvdan/bitw";
> +    description = "Bitwarden client implementing the freedesktop secrets API";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ lheckemann ma27 hexa raitobezarius ];

I signed up for this when I was actively considering to switch to bitwarden anyways soonish. Recently I decided against switching my entire setup for it, so I won't have a use for this software.

Hence, I don't think it makes sense to keep me listed here.

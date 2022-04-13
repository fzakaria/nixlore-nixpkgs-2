From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Wed, 13 Apr 2022 10:36:01 +0000
Message-ID: <166858.rc849334824@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r849334824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/lxd.nix b/pkgs/tools/admin/lxd/lxd.nix
> @@ -0,0 +1,75 @@
> [...]
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ fpletz marsam astralbijection ];
> +    platforms = platforms.linux;
> +  };
> +
> +  passthru.tests.lxd = nixosTests.lxd;
> +}
> +

passthru should be above meta, as meta should always be last.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: init at 1.22.1
Date: Fri, 18 Aug 2023 19:46:50 +0000
Message-ID: <250017.rc1298815682@nixpkgs.nixlore.dev>
In-Reply-To: <250017.patch.7e759ca7ddf5@nixpkgs.nixlore.dev>
References: <250017@nixpkgs.nixlore.dev> <250017.patch.7e759ca7ddf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250017#discussion_r1298815682
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  ldflags = [
> +    "-extldflags -static"
> +    "-X github.com/ddev/ddev/pkg/versionconstants.DdevVersion=${version}"
> +    "-X github.com/ddev/ddev/pkg/versionconstants.SegmentKey=${version}"
> +  ];
> +
> +  doCheck = false;

Explain why (in a comment):
```suggestion
  # <reason why>
  doCheck = false;
```

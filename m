From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 31 Jan 2023 11:56:22 +0000
Message-ID: <205954.rc1091824158@nixpkgs.nixlore.dev>
In-Reply-To: <205954.r1277030310@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.r1277030310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1091824158
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5586,6 +5586,12 @@
>      githubId = 86223025;
>      name = "helium";
>    };
> +  hellwolf = {

should be in a separate commit ordered before the commit where you add yourself to meta.maintainers https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers

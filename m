From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.8
Date: Wed, 29 Jul 2020 09:03:39 +0000
Message-ID: <93793.rc462150309@nixpkgs.nixlore.dev>
In-Reply-To: <93793.patch.2520c30d2323@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev> <93793.patch.2520c30d2323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793#discussion_r462150309
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4659,6 +4659,12 @@
>        fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49";
>      }];
>    };
> +  loafofpiecrust = {

IIRC, adding yourself as a maintainer is preferred to be a separate commit.

Something like, `maintainers: add loafofpiecrust`. Then apply the farge commit.

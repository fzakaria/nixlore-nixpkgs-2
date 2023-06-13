From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 01:31:03 +0000
Message-ID: <234615.rc1227412761@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227412761
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +                default = [ ];
> +                description = lib.mdDoc ''
> +                  List of data sources for the profile. An element can be an attrset,
> +                  or the path of an already compiled database. Each element is converted
> +                  to a file-db.
> +
> +                  A key is searched from up to down and the first result takes the
> +                  priorit. If a lock for a particular key is installed then the

priorit

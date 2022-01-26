From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: 2.5.1 -> 2.6.0
Date: Wed, 26 Jan 2022 10:23:59 +0000
Message-ID: <156648.rc792495708@nixpkgs.nixlore.dev>
In-Reply-To: <156648.patch.7366cd77ccde@nixpkgs.nixlore.dev>
References: <156648@nixpkgs.nixlore.dev> <156648.patch.7366cd77ccde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156648#discussion_r792495708
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33091,6 +33091,7 @@ with pkgs;
>      nix_2_3
>      nix_2_4
>      nix_2_5
> +    nix_2_6

Generally we don't keep old versions around unless there is a specific reason. So we should keep 2.3 but get rid of 2.4 and 2.5.

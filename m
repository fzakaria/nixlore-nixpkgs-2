From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nhost: init at 1.5.2
Date: Mon, 04 Sep 2023 23:30:33 +0000
Message-ID: <246506.rc1315229987@nixpkgs.nixlore.dev>
In-Reply-To: <246506.rc1280501423@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev> <246506.rc1280501423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506#discussion_r1315229987
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:

> Removing the first element produces a diff in two elements:

`lib` and `stdenv` were always the first elements. Then, at least in Nixpkgs, this particular case never happens.

And I believe this is too ugly and injustifiable for the input attrset.

From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-alpha.24 -> 1.0.0-alpha.31
Date: Wed, 06 Jan 2021 19:22:44 +0000
Message-ID: <108506.rc552916098@nixpkgs.nixlore.dev>
In-Reply-To: <108506.rc552600066@nixpkgs.nixlore.dev>
References: <108506@nixpkgs.nixlore.dev> <108506.rc552600066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108506#discussion_r552916098
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -1,26 +1,28 @@
>  { stdenv
> +, darwin

The alternative from greping nixpkgs seems to be to import `pkgs` and substitute `darwin` for `pkgs.darwin`.

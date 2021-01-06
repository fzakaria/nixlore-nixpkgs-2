From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-alpha.24 -> 1.0.0-alpha.31
Date: Wed, 06 Jan 2021 19:20:59 +0000
Message-ID: <108506.rc552915249@nixpkgs.nixlore.dev>
In-Reply-To: <108506.rc552600066@nixpkgs.nixlore.dev>
References: <108506@nixpkgs.nixlore.dev> <108506.rc552600066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108506#discussion_r552915249
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -1,26 +1,28 @@
>  { stdenv
> +, darwin

Should I import pkgs then? I am not sure what to do here.

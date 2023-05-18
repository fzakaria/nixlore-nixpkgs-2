From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libei: init at 1.0.0rc1
Date: Thu, 18 May 2023 10:59:05 +0000
Message-ID: <232421.rc1197684056@nixpkgs.nixlore.dev>
In-Reply-To: <232421.patch.82c4820ee7a9@nixpkgs.nixlore.dev>
References: <232421@nixpkgs.nixlore.dev> <232421.patch.82c4820ee7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232421#discussion_r1197684056
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libei/default.nix b/pkgs/development/libraries/libei/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "libei";
> +  version = "1.0.0rc1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "libinput";
> +    repo = "libei";
> +    rev = "0.99.1";

Why not use this as version instead? I understand the general OP, but "RC versions" are temporary anyway.

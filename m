From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Tue, 03 Oct 2023 12:42:47 +0000
Message-ID: <258341.rc1344037727@nixpkgs.nixlore.dev>
In-Reply-To: <258341.patch.30d510d152de@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev> <258341.patch.30d510d152de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#discussion_r1344037727
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nspr,
> +  nss,
> +  systemd,
> +  ...
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "bruno";
> +  version = "0.16.5";

0.17 is available right now

https://github.com/usebruno/bruno/releases/tag/v0.17.0

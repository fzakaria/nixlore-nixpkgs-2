From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sratoolkit: init at 2.11.3
Date: Mon, 21 Nov 2022 19:17:32 +0000
Message-ID: <197575.rc1028434142@nixpkgs.nixlore.dev>
In-Reply-To: <197575.rc1016453266@nixpkgs.nixlore.dev>
References: <197575@nixpkgs.nixlore.dev> <197575.rc1016453266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197575#discussion_r1028434142
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sratoolkit/default.nix b/pkgs/applications/science/biology/sratoolkit/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "sratoolkit";
> +
> +  version = "2.11.3";
> +
> +  libidn11 = libidn.overrideAttrs (old: {

The effort to build this from the sources is disproportionate.

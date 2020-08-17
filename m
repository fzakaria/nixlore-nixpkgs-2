From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Duplicity fix b2 backend
Date: Mon, 17 Aug 2020 20:58:04 +0000
Message-ID: <95714.rc471771248@nixpkgs.nixlore.dev>
In-Reply-To: <95714.patch.1a22ed49e5e6@nixpkgs.nixlore.dev>
References: <95714@nixpkgs.nixlore.dev> <95714.patch.1a22ed49e5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95714#discussion_r471771248
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  # requires unpackaged dependencies like liccheck
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Client library and utilities for access to B2 Cloud Storage (backblaze).";
> +    homepage = "https://github.com/Backblaze/b2-sdk-python";
> +    license = licenses.mit;

please add yourself as maintainer

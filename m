From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Duplicity fix b2 backend
Date: Thu, 17 Sep 2020 18:16:11 +0000
Message-ID: <95714.rc490462513@nixpkgs.nixlore.dev>
In-Reply-To: <95714.rc471771248@nixpkgs.nixlore.dev>
References: <95714@nixpkgs.nixlore.dev> <95714.rc471771248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95714#discussion_r490462513
X-GitHub-Login: Profpatsch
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

nope :)

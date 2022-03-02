From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Wed, 02 Mar 2022 21:16:43 +0000
Message-ID: <155134.rc818108692@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc815903367@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc815903367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r818108692
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  privy = python3Packages.buildPythonPackage rec {
> +    pname = "privy";
> +    version = "6.0.0";
> +    format = "wheel";
> +
> +    src = python3Packages.fetchPypi {
> +      inherit version;
> +      inherit pname;

applied in https://github.com/NixOS/nixpkgs/pull/155134/commits/6b30949169f06715eb8973b6ddb13b19467be98a

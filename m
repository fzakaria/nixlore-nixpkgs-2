From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sat, 22 Jan 2022 18:34:53 +0000
Message-ID: <155134.rc790171388@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc786564589@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc786564589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790171388
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  buildInputs = [
> +    fusePackages.fuse_2
> +  ];
> +
> +  meta = with lib; {
> +    description = "Allows you to mount your Dropbox folder as if it were a local filesystem or SMB share";
> +    homepage = "https://thelig.ht/code/dbxfs/";
> +    license = licenses.gpl3;

Applied in https://github.com/NixOS/nixpkgs/pull/155134/commits/52203166abaa5c196179f0ec3d0268fa3f860b2e

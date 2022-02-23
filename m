From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Wed, 23 Feb 2022 22:08:15 +0000
Message-ID: <155134.rc813366412@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc790176857@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc790176857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r813366412
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +in
> +python3Packages.buildPythonApplication rec {
> +  pname = "dbxfs";
> +  version = "1.0.58";
> +
> +  src = fetchgit {
> +    url = "https://thelig.ht/code/dbxfs";
> +    deepClone = true; # this repo doesn't support shallow cloning

Done in https://github.com/NixOS/nixpkgs/pull/155134/commits/2ed350741f44677c2277f9c45ad4ae97f0dfd054

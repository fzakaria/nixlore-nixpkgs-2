From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sat, 22 Jan 2022 19:45:47 +0000
Message-ID: <155134.rc790178387@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc790176857@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc790176857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790178387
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

We _could_ probably use pypi instead of building from source though? https://pypi.org/project/dbxfs/
Not worth it IMHO...

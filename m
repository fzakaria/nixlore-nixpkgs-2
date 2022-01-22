From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sat, 22 Jan 2022 19:33:29 +0000
Message-ID: <155134.rc790177342@nixpkgs.nixlore.dev>
In-Reply-To: <155134.patch.6b30949169f0@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.patch.6b30949169f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790177342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "dbxfs";
> +  version = "1.0.58";
> +
> +  src = fetchgit {
> +    url = "https://thelig.ht/code/dbxfs";
> +    deepClone = true; # this repo doesn't support shallow cloning
> +    # rev = "refs/tags/v${version}"; # this doesn't seem to work, getting "Unrecognized git object type: tag"

I don't know what limited software the person is using but the "tags" are not git tags and are not transmitted to the client.

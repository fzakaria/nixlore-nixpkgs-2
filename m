From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.drivelib: init at 0.3.0, python3Packages.expiringdict: init at 1.2.1, git-annex-remote-googledrive: init at 1.3.0
Date: Wed, 25 Nov 2020 19:26:51 +0000
Message-ID: <104919.rc530598521@nixpkgs.nixlore.dev>
In-Reply-To: <104919.patch.e9f12cd9dbf6@nixpkgs.nixlore.dev>
References: <104919@nixpkgs.nixlore.dev> <104919.patch.e9f12cd9dbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104919#discussion_r530598521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1031scjwd5mc2igayg4rbmvb89xdxf1fwkw2101kq3p0grvikp0c";
> +  };
> +
> +  propagatedBuildInputs = [ annexremote drivelib GitPython tenacity humanfriendly ];
> +
> +  # no tests

```suggestion
  # package does not contain tests
```

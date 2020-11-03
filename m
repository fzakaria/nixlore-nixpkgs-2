From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 22:04:40 +0000
Message-ID: <102668.rc516982427@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.ac8750731400@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.ac8750731400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r516982427
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/md4c/default.nix b/pkgs/development/libraries/md4c/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "md4c";
> +  version = "release-0.4.6";
> +  src = fetchFromGitHub {
> +    owner = "mity";
> +    repo = "md4c";
> +    rev = version;
> +    sha256 = "0km84rmcrczq4n87ryf3ffkfbjh4jim361pbld0z8wgp60rz08dh";
> +  };

nit
```suggestion
  };

```

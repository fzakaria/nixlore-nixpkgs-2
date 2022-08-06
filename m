From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Sat, 06 Aug 2022 21:54:18 +0000
Message-ID: <171878.rc939579069@nixpkgs.nixlore.dev>
In-Reply-To: <171878.patch.6fa5ee6a4d42@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev> <171878.patch.6fa5ee6a4d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#discussion_r939579069
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafdav/default.nix b/pkgs/applications/networking/seafdav/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafdav";
> +    rev = "v8.0.8-server";
> +    sha256 = "1gpvmfamjbw90gh9njgmba58qnzxji1w1sra46spnhi9k778mds3";
> +  };
> +
> +  dontBuild = true;

Please add a comment justifying this.

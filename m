From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sat, 22 Jan 2022 19:34:14 +0000
Message-ID: <155134.rc790177412@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc790176887@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc790176887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790177412
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +    # crashes looking for libfuse in build_ext (?)
> +    doCheck = false;
> +
> +    propagatedBuildInputs = [
> +      fusepyng
> +    ];
> +  };

I considered that but wouldn't that mean I'd be the maintainer for those packages? I'm only interested in maintaining this dbxfs application really.

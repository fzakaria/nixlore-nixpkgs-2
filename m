From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soupault: init at 3.1.0
Date: Mon, 16 Aug 2021 13:19:23 +0000
Message-ID: <134306.rc689530424@nixpkgs.nixlore.dev>
In-Reply-To: <134306.patch.0c6dd2ceb466@nixpkgs.nixlore.dev>
References: <134306@nixpkgs.nixlore.dev> <134306.patch.0c6dd2ceb466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134306#discussion_r689530424
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  useDune2 = true;
> +
> +  src = fetchgit {
> +    url = "https://github.com/dmbaturin/soupault.git";
> +    rev = "${version}";
> +    sha256 = "sha256-SVNC2DbdciunSKTCmmX0SqaEXMe1DkVX4VJTqriI8Y4=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "dmbaturin";
	 repo = pname;
    rev = version;
    sha256 = "sha256-SVNC2DbdciunSKTCmmX0SqaEXMe1DkVX4VJTqriI8Y4=";
  };
```

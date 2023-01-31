From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wakapi: init at 2.6.1
Date: Tue, 31 Jan 2023 01:44:41 +0000
Message-ID: <213669.rc1091340137@nixpkgs.nixlore.dev>
In-Reply-To: <213669.patch.eaaaf9216609@nixpkgs.nixlore.dev>
References: <213669@nixpkgs.nixlore.dev> <213669.patch.eaaaf9216609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213669#discussion_r1091340137
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wakapi/default.nix b/pkgs/tools/misc/wakapi/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1bhd96la2ipwna9lic50pd5klcc3xj9yqd5rd1cgzznbm4ylpjqb";
> +  };
> +
> +  vendorHash = "sha256-fkSXaP9hHCCyO8mFB5CKPExifuNjTvDnXupjCVllG9I";
> +
> +  excludedPackages = [ "scripts" ];

Better add a comment for the exclusion of packages.

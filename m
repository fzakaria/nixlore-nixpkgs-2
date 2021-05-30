From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3rs: init at 0.4.8
Date: Sun, 30 May 2021 02:03:02 +0000
Message-ID: <124884.rc642006133@nixpkgs.nixlore.dev>
In-Reply-To: <124884.patch.df0f92daeed0@nixpkgs.nixlore.dev>
References: <124884@nixpkgs.nixlore.dev> <124884.patch.df0f92daeed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124884#discussion_r642006133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/s3rs/default.nix b/pkgs/tools/networking/s3rs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "s3rs";
> +  version = "0.4.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "yanganto";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-qBeU0Cn1DjAYDhvhwKBHMOscmivPIClKgAOsREYzRYY=";

```suggestion
    sha256 = "0sxjhqngpryzc6nxcrfmvfff4j8bfjj4zw57lqixal3v4kkh90lm";
```

From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcl: init at 0.6.1
Date: Sat, 15 May 2021 14:06:40 +0000
Message-ID: <123060.rc632953627@nixpkgs.nixlore.dev>
In-Reply-To: <123060.patch.cba07da6b198@nixpkgs.nixlore.dev>
References: <123060@nixpkgs.nixlore.dev> <123060.patch.cba07da6b198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123060#discussion_r632953627
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/octomap/default.nix b/pkgs/development/libraries/octomap/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "1.9.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "OctoMap";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "03v341dffa0pfzmf2431xb5nq50zq9zlhgl6k2aa3fsza5xmbb70";
> +  } + "/octomap";

```suggestion
  };
  
  sourceRoot = "source/octomap";
```

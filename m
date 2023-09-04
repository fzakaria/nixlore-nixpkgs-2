From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tau-hydrogen: init at 1.0.11
Date: Mon, 04 Sep 2023 17:47:39 +0000
Message-ID: <251846.rc1315141203@nixpkgs.nixlore.dev>
In-Reply-To: <251846.patch.ef8ed516be80@nixpkgs.nixlore.dev>
References: <251846@nixpkgs.nixlore.dev> <251846.patch.ef8ed516be80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251846#discussion_r1315141203
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tau-hydrogen/default.nix b/pkgs/data/icons/tau-hydrogen/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "1.0.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "tau-OS";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-ECrRWWS/Am0lfCIJw/BVZg53oLw79Im8d8KgAYxE+pw=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "tau-OS";
    repo = "tau-hydrogen";
    rev = finalAttrs.version;
    hash = "sha256-ECrRWWS/Am0lfCIJw/BVZg53oLw79Im8d8KgAYxE+pw=";
  };
```

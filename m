From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Sat, 08 Apr 2023 23:33:33 +0000
Message-ID: <212426.rc1161170040@nixpkgs.nixlore.dev>
In-Reply-To: <212426.r1376816132@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev> <212426.r1376816132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1161170040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jazz2/sources.nix b/pkgs/games/jazz2/sources.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "deathkiller";
> +    repo = "${pname}-native";
> +    rev = version;
> +    sha256 = "U+V3332z09085p+i5Nev2dBiAFH6FApXgZS/XJe6ijQ=";
> +  };
> +}

```suggestion
```

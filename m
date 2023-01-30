From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lout: 3.40 -> 3.42.2
Date: Mon, 30 Jan 2023 00:09:32 +0000
Message-ID: <204873.rc1090083869@nixpkgs.nixlore.dev>
In-Reply-To: <204873.patch.95c17b8e72da@nixpkgs.nixlore.dev>
References: <204873@nixpkgs.nixlore.dev> <204873.patch.95c17b8e72da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204873#discussion_r1090083869
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lout/default.nix b/pkgs/tools/typesetting/lout/default.nix
> @@ -1,27 +1,19 @@
> [...]
> -    # https://build.opensuse.org/request/show/843612
> -    ./CVE-2019-19917-and-CVE-2019-19918.patch
> -  ];
> +  src = fetchFromGitHub {
> +    owner = "william8000";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-rzCRxmwppBno6o4RM2GjE0pe/5yvyzyo375XdfX04As=";

```suggestion
    hash = "sha256-rzCRxmwppBno6o4RM2GjE0pe/5yvyzyo375XdfX04As=";
```

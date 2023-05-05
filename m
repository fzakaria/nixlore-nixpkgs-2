From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: unstable-2021-09-24 -> unstable-2023-05-02
Date: Fri, 05 May 2023 06:05:55 +0000
Message-ID: <229986.rc1185726841@nixpkgs.nixlore.dev>
In-Reply-To: <229986.patch.58421a97abd4@nixpkgs.nixlore.dev>
References: <229986@nixpkgs.nixlore.dev> <229986.patch.58421a97abd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229986#discussion_r1185726841
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -15,18 +15,21 @@
> [...]
> +, fmt_8
> +, nlohmann_json
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "giada";
> -  version = "unstable-2021-09-24";
> +  version = "0.25.0";

```suggestion
  version = "unstable-2023-05-02";
```

Doesn't appear in https://github.com/monocasual/giada/releases, nor does it have a tag.

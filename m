From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sat, 16 Sep 2023 16:59:40 +0000
Message-ID: <253004.rc1327984005@nixpkgs.nixlore.dev>
In-Reply-To: <253004.patch.6f66321bf79e@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.patch.6f66321bf79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1327984005
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schemainspect/default.nix b/pkgs/development/python-modules/schemainspect/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pname = "schemainspect";
> +  version = "3.1.1663587362";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "djrobstep";
> +    repo = pname;
> +    rev = "066262d6fb4668f874925305a0b7dbb3ac866882";

```suggestion
    repo = pname;
    # no tags on github, version patch number is unix time.
    rev = "066262d6fb4668f874925305a0b7dbb3ac866882";
```

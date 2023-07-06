From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 13:06:40 +0000
Message-ID: <241741.rc1254410998@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254410998
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/colorstorm/default.nix b/pkgs/applications/misc/colorstorm/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  name = "colorstorm";
> +  src = fetchFromGitHub
> +    {
> +      repo = "colorstorm";
> +      owner = "benbusby";
> +      rev = "3a05f395da5e72d0d041268cd532ebd22e949cf6";
> +      sha256 = "sha256-4vrPoYIdfnoTCu6AiM355P8x0pI9P3V76bDMTRhJEv8=";
> +    };

```suggestion
  src = fetchFromGitHub {
     owner = "benbusby";
     repo = "colorstorm";
     rev = "v2.0.0";
     hash = "sha256-4vrPoYIdfnoTCu6AiM355P8x0pI9P3V76bDMTRhJEv8=";
    };
```

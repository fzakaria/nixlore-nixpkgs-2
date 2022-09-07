From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceportal: init at 2021-11-15
Date: Wed, 07 Sep 2022 05:55:23 +0000
Message-ID: <144131.rc964409404@nixpkgs.nixlore.dev>
In-Reply-To: <144131.patch.a6a21f9e2685@nixpkgs.nixlore.dev>
References: <144131@nixpkgs.nixlore.dev> <144131.patch.a6a21f9e2685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144131#discussion_r964409404
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iceportal/default.nix b/pkgs/tools/misc/iceportal/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "f73278c28cb5de53e6ab5ec0a99c0e606582cc3d";
> +    sha256 = "0lg5iaj9pb3am7i17zfl33pv9bkwbfxaz9wc6s9m1z6mxg4s0a1y";
> +  };
> +
> +  vendorSha256 = "1in0gf4adhlwxphqm56dyv4dn81m7v9in26nd26zjf5ggfq8s3sb";
> +
> +  meta = with lib; {
> +    description = "client to interact with the REST API of iceportal.de";

```suggestion
    description = "Client to interact with the REST API of iceportal.de";
```

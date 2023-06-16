From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Fri, 16 Jun 2023 09:03:07 +0000
Message-ID: <226734.rc1231987214@nixpkgs.nixlore.dev>
In-Reply-To: <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.patch.a21ee82a38fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1231987214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -1,59 +1,108 @@
> [...]
> +, protobuf3_21
> +, pythonSupport ? true
>  }:
>  
>  # Python Support
>  #
>  # When enabling Python support a wheel is made and stored in a `dist` output.
>  # This wheel is then installed in a separate derivation.

```suggestion
```

yes, this is how the python infrastructure works

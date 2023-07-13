From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Thu, 13 Jul 2023 21:20:59 +0000
Message-ID: <240333.rc1263064899@nixpkgs.nixlore.dev>
In-Reply-To: <240333.patch.a9bef3d296c7@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev> <240333.patch.a9bef3d296c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#discussion_r1263064899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -1,203 +1,119 @@
> [...]
> +        chmod -x "$path"
> +      done
>      '';
> +  };
> +
> +  fetchAttrs = {
> +    sha256 = bazelDepsSha256;
> +  };

```suggestion
  fetchAttrs.sha256 = bazelDepsSha256;
```

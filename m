From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 22:59:16 +0000
Message-ID: <190129.rc1445450889@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445450889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/vmr.nix b/pkgs/development/compilers/dotnet/sdk/vmr.nix
> @@ -0,0 +1,189 @@
> [...]
> +    # If version is set, it overrides the version of certain packages, such as
> +    # newtonsoft-json, which breaks things that depend on it.
> +
> +    # CLR_CC/CXX need to be set to stop the build system from using clang-11,
> +    # which is unwrapped
> +
> +    # icu needs to be in the LD path so the newly built libraries will work
> +    # before being patched in fixup

```suggestion
    # CLR_CC/CXX need to be set to stop the build system from using clang-11, which is unwrapped

    # icu needs to be in the LD path so the newly built libraries will work before being patched in fixup
```

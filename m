From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotools: Init at 1.6
Date: Tue, 02 Feb 2021 09:19:28 +0000
Message-ID: <111632.rc568441905@nixpkgs.nixlore.dev>
In-Reply-To: <111632.patch.f639ec7fc8fa@nixpkgs.nixlore.dev>
References: <111632@nixpkgs.nixlore.dev> <111632.patch.f639ec7fc8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111632#discussion_r568441905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iotools/default.nix b/pkgs/tools/misc/iotools/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description = ''
> +      Provides a set of simple command line tools which allow access to
> +      hardware device registers. Supported register interfaces include PCI,
> +      IO, memory mapped IO, SMBus, CPUID, and MSR. Also included are some
> +      utilities which allow for simple arithmetic, logical, and other
> +      operations.
> +    '';

```suggestion
    description = "Set of simple command line tools which allow access to
      hardware device registers";
    longDescription = ''
      Provides a set of simple command line tools which allow access to
      hardware device registers. Supported register interfaces include PCI,
      IO, memory mapped IO, SMBus, CPUID, and MSR. Also included are some
      utilities which allow for simple arithmetic, logical, and other
      operations.
    '';
```

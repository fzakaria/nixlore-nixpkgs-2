From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Wed, 31 May 2023 08:03:22 +0000
Message-ID: <235041.rc1211253101@nixpkgs.nixlore.dev>
In-Reply-To: <235041.patch.0d9142d4df02@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev> <235041.patch.0d9142d4df02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#discussion_r1211253101
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -151,3 +151,60 @@ in buildDotnetModule rec {
> [...]
> +which will not always work.
> +
> +The third, and preferred way, is packaging the tool into a Nix derivation.
> +
> +### Packaging Dotnet global tools {#packaging-dotnet-global-tools}
> +
> +Dotnet global tools are standard .NET binaries, just made available through a special
> +NuGet package. Therefore, they can be build and packaged like every .NET application,

```suggestion
NuGet package. Therefore, they can be built and packaged like every .NET application,
```

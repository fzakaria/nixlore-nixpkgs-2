From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Wed, 31 May 2023 08:06:09 +0000
Message-ID: <235041.rc1211256346@nixpkgs.nixlore.dev>
In-Reply-To: <235041.patch.0d9142d4df02@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev> <235041.patch.0d9142d4df02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#discussion_r1211256346
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -151,3 +151,60 @@ in buildDotnetModule rec {
> [...]
> +If however the source is not available or difficult to build, the
> +`buildDotnetGlobalTool` helper can be used, which will package the tool
> +straight from its NuGet package.
> +
> +This helper has the same arguments as `buildDotnetModule`, with a few differences:
> +
> +* `pname` and `version` are required, and will be used to find the NuGet package of the tool
> +* `nugetName` can be used to override the NuGet package name that will be downloaded, if its different from `pname`

```suggestion
* `nugetName` can be used to override the NuGet package name that will be downloaded, if it's different from `pname`
```

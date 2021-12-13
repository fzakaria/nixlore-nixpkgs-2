From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 17:40:02 +0000
Message-ID: <150066.rc767979981@nixpkgs.nixlore.dev>
In-Reply-To: <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767979981
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -85,20 +87,25 @@ To package Dotnet applications, you can use `buildDotnetModule`. This has simila
>  * `dotnetBuildFlags` can be used to pass flags to `dotnet build`.
>  * `dotnetTestFlags` can be used to pass flags to `dotnet test`.
>  * `dotnetInstallFlags` can be used to pass flags to `dotnet install`.
> +* `dotnetPackFlags` can be used to pass flags to `dotnet pack`. Used only if `packNupkg` is set as `true`.

Just a tiny wording nit :)
```suggestion
* `dotnetPackFlags` can be used to pass flags to `dotnet pack`. Used only if `packNupkg` is set to `true`.
```

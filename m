From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 13:48:50 +0000
Message-ID: <150066.rc767772668@nixpkgs.nixlore.dev>
In-Reply-To: <150066.rc767756104@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.rc767756104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767772668
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -21,11 +21,22 @@
>  # Unfortunately, dotnet has no method for doing this automatically.
>  # If unset, all executables in the projects root will get installed. This may cause bloat!
>  , executables ? null
> +# Pack module as nupkg and push it to `$out/share`. Disabled by default

Documentation for this and `projectReferences` should get added. For that one, a real world example might be nice.

See https://github.com/NixOS/nixpkgs/blob/0dadd5fabb2a10d39e2641b5b7857ea1131517a6/doc/languages-frameworks/dotnet.section.md#packaging-a-dotnet-application-packaging-a-dotnet-application.

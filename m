From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Tue, 08 Feb 2022 21:46:40 +0000
Message-ID: <158613.rc802086105@nixpkgs.nixlore.dev>
In-Reply-To: <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r802086105
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -51,20 +73,30 @@ let
> [...]
> +    rec {
> +      pname = "hadoop";
> +      version = "3.3.1";
> +      sha256 = {
> +        x86_64-linux = "1b3v16ihysqaxw8za1r5jlnphy8dwhivdx2d0z64309w57ihlxxd";
> +        x86_64-darwin = "1b3v16ihysqaxw8za1r5jlnphy8dwhivdx2d0z64309w57ihlxxd";
> +        aarch64-linux = "sha256-v1Om2pk0wsgKBghRD2wgTSHJoKd3jkm1wPKAeDcKlgI=";
> +        aarch64-darwin = "sha256-v1Om2pk0wsgKBghRD2wgTSHJoKd3jkm1wPKAeDcKlgI=";

there should be some instruction on how to generate the shas

E.g. `nix-prefetch-url ...`

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: document fakeNss, binSh
Date: Fri, 22 Jul 2022 07:32:12 +0000
Message-ID: <174093.rc927372848@nixpkgs.nixlore.dev>
In-Reply-To: <174093.patch.6e254a6c353b@nixpkgs.nixlore.dev>
References: <174093@nixpkgs.nixlore.dev> <174093.patch.6e254a6c353b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174093#discussion_r927372848
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -312,3 +312,31 @@ buildImage {
> [...]
> +```nix
> +buildImage {
> +  name = "shadow-basic";
> +
> +  contents = [
> +    binSh
> +    fakeNss
> +  ]

I've deprecated `buildImage` `contents`. You can use `copyToRoot = buildEnv ...` here.
See https://github.com/NixOS/nixpkgs/pull/179801/files

From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Thu, 16 Mar 2023 18:13:12 +0000
Message-ID: <206407.rc1139183873@nixpkgs.nixlore.dev>
In-Reply-To: <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1139183873
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -0,0 +1,52 @@
> +{ buildDotnetModule, mkNugetDeps, emptyFile, lib, dotnet-sdk }:
> +let

this doesnt seem to need to be in a `let in` binding, instead have the `buildDotnetModule` at the root of the file

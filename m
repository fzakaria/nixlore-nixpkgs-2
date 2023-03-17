From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Fri, 17 Mar 2023 16:50:21 +0000
Message-ID: <206407.rc1140476123@nixpkgs.nixlore.dev>
In-Reply-To: <206407.rc1139183873@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.rc1139183873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1140476123
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -0,0 +1,52 @@
> +{ buildDotnetModule, mkNugetDeps, emptyFile, lib, dotnet-sdk }:
> +let

@mdarocha this seems to be needed for this line: `<add key="nugetSource" value="${fsautocomplete.passthru.nuget-source}/lib" />`

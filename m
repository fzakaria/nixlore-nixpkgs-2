From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Thu, 02 Jun 2022 05:30:35 +0000
Message-ID: <173889.rc887571303@nixpkgs.nixlore.dev>
In-Reply-To: <173889.patch.0d8b21b3c840@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev> <173889.patch.0d8b21b3c840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#discussion_r887571303
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
> @@ -53,7 +53,7 @@
>    dotnetFixupHook = callPackage ({ }:
>      makeSetupHook {
>        name = "dotnet-fixup-hook";
> -      deps = [ dotnet-runtime makeWrapper ];

Is makeWrapper unused in .net packages?

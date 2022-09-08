From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:19:04 +0000
Message-ID: <190129.rc965888860@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965520984@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965520984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965888860
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -1,15 +1,15 @@
>  { buildDotnetModule

Agreed.  I might keep this one WIP PR to show the impacts on packages using the source built sdk, and then put together some smaller incremental PRs (e.g. just adding the source built sdk package without using it anywhere).

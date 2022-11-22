From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: 0.24.1 -> 0.28.0
Date: Tue, 22 Nov 2022 23:22:40 +0000
Message-ID: <202314.rc1029906742@nixpkgs.nixlore.dev>
In-Reply-To: <202314.patch.79017c764dcf@nixpkgs.nixlore.dev>
References: <202314@nixpkgs.nixlore.dev> <202314.patch.79017c764dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202314#discussion_r1029906742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/process-compose/default.nix b/pkgs/applications/misc/process-compose/default.nix
> @@ -15,7 +15,7 @@ buildGoModule rec {
>      sha256 = "TKLLq6I+Mcvdz51m8nydTWcslBcQlJCJFoJ10SgfVWU=";

You must update the hash otherwise we will keep using the old version

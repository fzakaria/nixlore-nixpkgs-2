From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Sun, 17 Jan 2021 09:53:36 +0000
Message-ID: <102668.rc559122272@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r559122272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/default.nix b/pkgs/os-specific/linux/nixos-rebuild/default.nix
> @@ -1,14 +1,22 @@
> -{ substituteAll, runtimeShell, jq, nix, lib }:

I think you did some mistake when rebasing. Please drop the changes to nixos-rebuild.

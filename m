From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update darwin sdk hashes
Date: Thu, 26 Jan 2023 14:52:28 +0000
Message-ID: <210449.rc1087952251@nixpkgs.nixlore.dev>
In-Reply-To: <210449.patch.7abd144913c6@nixpkgs.nixlore.dev>
References: <210449@nixpkgs.nixlore.dev> <210449.patch.7abd144913c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210449#discussion_r1087952251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/boot.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/boot.nix
> @@ -11,8 +11,8 @@
>  # the more recent adv_cmds release is used for everything else in this package
>  
>  let recentAdvCmds = fetchzip {

Pelase use fetchFromGitHub

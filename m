From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove issue #56943 workarounds
Date: Fri, 17 Feb 2023 18:24:06 +0000
Message-ID: <215715.rc1110181824@nixpkgs.nixlore.dev>
In-Reply-To: <215715.rc1103445632@nixpkgs.nixlore.dev>
References: <215715@nixpkgs.nixlore.dev> <215715.rc1103445632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215715#discussion_r1110181824
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cambalache/default.nix b/pkgs/development/tools/cambalache/default.nix
> @@ -40,6 +40,8 @@ python3.pkgs.buildPythonApplication rec {
>      desktop-file-utils # for update-desktop-database
>      shared-mime-info # for update-mime-database
>      wrapGAppsHook
> +    gtk4 # checks for broadwayd and gtk4-broadwayd during configure

patched

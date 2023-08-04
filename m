From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add meta.mainProgram
Date: Fri, 04 Aug 2023 21:14:15 +0000
Message-ID: <247095.rc1284853511@nixpkgs.nixlore.dev>
In-Reply-To: <247095.rc1284262028@nixpkgs.nixlore.dev>
References: <247095@nixpkgs.nixlore.dev> <247095.rc1284262028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247095#discussion_r1284853511
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
> @@ -47,6 +47,7 @@
>    firebase-tools = "firebase";
>    fkill-cli = "fkill";
>    fleek-cli = "fleek";
> +  flood = "flood";

In fact, `nix eval -f. nodePackages.flood.outPath` works on my tree, so something might have broken when merging? :thinking:

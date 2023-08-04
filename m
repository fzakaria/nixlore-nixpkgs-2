From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add meta.mainProgram
Date: Fri, 04 Aug 2023 10:34:28 +0000
Message-ID: <247095.rc1284262028@nixpkgs.nixlore.dev>
In-Reply-To: <247095.patch.feac9edf6a4f@nixpkgs.nixlore.dev>
References: <247095@nixpkgs.nixlore.dev> <247095.patch.feac9edf6a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247095#discussion_r1284262028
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

Not technically different from `name`, but still getting a warning so despite the comment at the top of the file, I added it.

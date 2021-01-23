From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sat, 23 Jan 2021 20:48:31 +0000
Message-ID: <110620.rc563197728@nixpkgs.nixlore.dev>
In-Reply-To: <110620.rc563188967@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.rc563188967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563197728
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
> @@ -6,12 +6,12 @@
>  
>  let
>    nodeEnv = import ./node-env.nix {
> -    inherit (pkgs) stdenv python2 util-linux runCommand writeTextFile;
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;

If I understand the situation correctly it may make sense to hold off on merging anything touching nodePackages until the node2nix update is complete. I would then think I could re-run node2nix without producing these diffs.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 18:53:43 +0000
Message-ID: <169618.rc855503656@nixpkgs.nixlore.dev>
In-Reply-To: <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855503656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -1,53 +1,40 @@
> [...]
> -, dpkg
> -, autoPatchelfHook
> -, writeShellScript
> -, curl
> -, jq
> -, common-updater-scripts
> -}:
> +{ stdenv, lib, fetchurl, dpkg, writeShellScript, curl, jq, autoPatchelfHook

Could you please preserve the formatting? Having multiple dependencies on the same line makes it difficult to use `git blame`.

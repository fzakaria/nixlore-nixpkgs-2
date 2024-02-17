From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coffeegrindsize: init at unstable-2021-04-20
Date: Sat, 17 Feb 2024 05:26:21 +0000
Message-ID: <257017.rc1493220829@nixpkgs.nixlore.dev>
In-Reply-To: <257017.rc1493107836@nixpkgs.nixlore.dev>
References: <257017@nixpkgs.nixlore.dev> <257017.rc1493107836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257017#discussion_r1493220829
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coffeegrindsize/default.nix b/pkgs/applications/misc/coffeegrindsize/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, python3, fetchFromGitHub }:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "coffeegrindsize";
> +  # no tags in the repo
> +  version = "unstable-2021-04-20";

Thanks! I've missed that change

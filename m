From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnd-tools: init at unstable-2021-02-18
Date: Wed, 07 Jul 2021 20:23:32 +0000
Message-ID: <129496.rc665682212@nixpkgs.nixlore.dev>
In-Reply-To: <129496.rc665658948@nixpkgs.nixlore.dev>
References: <129496@nixpkgs.nixlore.dev> <129496.rc665658948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129496#discussion_r665682212
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dnd-tools/default.nix b/pkgs/applications/misc/dnd-tools/default.nix
> @@ -0,0 +1,29 @@
> +{ python3, fetchFromGitHub, fetchpatch, lib }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "dnd-tools";
> +  version = "baefb9e";

18 will be better. GitHub shows as 19 Feb but actual commit date is 18th.

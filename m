From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hushboard: init at 2021-03-17
Date: Fri, 08 Oct 2021 16:15:58 +0000
Message-ID: <140682.rc725143031@nixpkgs.nixlore.dev>
In-Reply-To: <140682.rc722866137@nixpkgs.nixlore.dev>
References: <140682@nixpkgs.nixlore.dev> <140682.rc722866137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140682#discussion_r725143031
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
> @@ -0,0 +1,69 @@
> +{ lib
> +, buildPythonApplication
> +, fetchFromGitHub
> +, wrapGAppsHook

> [Arguments should be listed in the order they are used, with the exception of lib, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)

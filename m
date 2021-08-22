From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] octoprint: 1.5.3 -> 1.6.1
Date: Sun, 22 Aug 2021 15:57:51 +0000
Message-ID: <135302.rc693522071@nixpkgs.nixlore.dev>
In-Reply-To: <135302.rc693521134@nixpkgs.nixlore.dev>
References: <135302@nixpkgs.nixlore.dev> <135302.rc693521134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135302#discussion_r693522071
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -2,7 +2,8 @@
>  , stdenv
>  , lib
>  , fetchFromGitHub
> -, python3
> +, python38

Tracking the python environment (interpreter & overrides) in two different files doesn't seem like a great idea.

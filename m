From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomodoro: init at 0.1.0
Date: Mon, 26 Sep 2022 07:41:53 +0000
Message-ID: <182212.rc979666703@nixpkgs.nixlore.dev>
In-Reply-To: <182212.rc979457817@nixpkgs.nixlore.dev>
References: <182212@nixpkgs.nixlore.dev> <182212.rc979457817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182212#discussion_r979666703
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchFromGitHub, rustPlatform }:

this also requires a `buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Foundation ];` in the derivation

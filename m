From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: use nix (2.4) and remove enableFlakes
Date: Tue, 09 Nov 2021 20:43:21 +0000
Message-ID: <145236.rc746020507@nixpkgs.nixlore.dev>
In-Reply-To: <145236.rc745955865@nixpkgs.nixlore.dev>
References: <145236@nixpkgs.nixlore.dev> <145236.rc745955865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145236#discussion_r746020507
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -2,14 +2,8 @@
>  , stdenv
>  , fetchFromGitHub
>  , gnugrep
> -, nixStable
> -, nixUnstable
> -, enableFlakes ? false

Still should be kept for a short time in case nixpkgs and home-manager is not in sync. It can be a no-op so we don't loose anything.

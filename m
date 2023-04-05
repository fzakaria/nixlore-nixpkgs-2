From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trurl: init at 0.3
Date: Wed, 05 Apr 2023 09:27:08 +0000
Message-ID: <224526.rc1158264262@nixpkgs.nixlore.dev>
In-Reply-To: <224526.rc1158228230@nixpkgs.nixlore.dev>
References: <224526@nixpkgs.nixlore.dev> <224526.rc1158228230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224526#discussion_r1158264262
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchFromGitHub, runCommand, curl, perl }:

Yeah, it is not required, it's merely a leftover.
Thanks, fixed!

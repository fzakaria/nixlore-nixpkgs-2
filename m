From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Fri, 22 Apr 2022 20:52:00 +0000
Message-ID: <110962.rc856560534@nixpkgs.nixlore.dev>
In-Reply-To: <110962.rc851683290@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.rc851683290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r856560534
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
> @@ -0,0 +1,71 @@
> +{ stdenv, lib, fetchFromGitHub, installShellFiles
> +, bash, git
> +}:
> +stdenv.mkDerivation rec {
> +  version = "5.7.8";

I don't currently have time to. The script is enormous and somewhat messy and this interacts poorly with wrapping. I'm mostly hoping resholve becomes advanced enough to deal with it automatically.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Mon, 26 Apr 2021 00:50:28 +0000
Message-ID: <119038.rc619910843@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r619910843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/common.nix b/pkgs/applications/blockchains/bisq-desktop/common.nix
> @@ -0,0 +1,41 @@
> [...]
> +, gradleGen
> +, gnome2
> +}:
> +rec {
> +  pname = "bisq-desktop";
> +  version = "1.6.2";
> +
> +  src = (fetchgit rec {

Please use fetchFromGitHub.

From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaeles: init at 0.17
Date: Sun, 02 Jan 2022 22:54:39 +0000
Message-ID: <153248.rc777261754@nixpkgs.nixlore.dev>
In-Reply-To: <153248.patch.12ca21660a20@nixpkgs.nixlore.dev>
References: <153248@nixpkgs.nixlore.dev> <153248.patch.12ca21660a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153248#discussion_r777261754
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jaeles/default.nix b/pkgs/tools/security/jaeles/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "jaeles";
> +  version = "0.17";
> +  rev = "7ccb068279cded1121eacc5a962c14b2064a1859";

Where is rev used?

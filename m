From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclint: init at 0.3.4
Date: Fri, 26 Aug 2022 03:33:09 +0000
Message-ID: <188300.rc955619520@nixpkgs.nixlore.dev>
In-Reply-To: <188300.patch.8f3ad850f74c@nixpkgs.nixlore.dev>
References: <188300@nixpkgs.nixlore.dev> <188300.patch.8f3ad850f74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188300#discussion_r955619520
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/eclint/default.nix b/pkgs/development/tools/eclint/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, buildGoModule
> +, fetchFromGitLab
> +}:
> +
> +buildGoModule
> +rec {
> +  pname = "eclint";
> +  version = "0.3.3";

https://gitlab.com/greut/eclint/-/releases/v0.3.4

From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rufo (Ruby formatter): init at 0.12.0
Date: Wed, 21 Oct 2020 06:39:57 +0000
Message-ID: <100663.rc509024138@nixpkgs.nixlore.dev>
In-Reply-To: <100663.rc509008093@nixpkgs.nixlore.dev>
References: <100663@nixpkgs.nixlore.dev> <100663.rc509008093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100663#discussion_r509024138
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rufo/default.nix b/pkgs/development/tools/rufo/default.nix
> @@ -0,0 +1,16 @@
> +{ bundlerApp, bundlerUpdateScript, lib }:
> +
> +bundlerApp {
> +  pname = "rufo";
> +  gemdir = ./.;
> +  exes = [ "rufo" ];
> +
> +  passthru.updateScript = bundlerUpdateScript "rufo";

Thanks for clarifying!

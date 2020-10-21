From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rufo (Ruby formatter): init at 0.12.0
Date: Wed, 21 Oct 2020 04:21:32 +0000
Message-ID: <100663.rc508980640@nixpkgs.nixlore.dev>
In-Reply-To: <100663.rc508519313@nixpkgs.nixlore.dev>
References: <100663@nixpkgs.nixlore.dev> <100663.rc508519313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100663#discussion_r508980640
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rufo/default.nix b/pkgs/development/tools/rufo/default.nix
> @@ -0,0 +1,16 @@
> +{ bundlerEnv, bundlerUpdateScript, ruby, lib }:
> +
> +bundlerEnv {

Yeah, I think `ruby.withPackages` is relatively new and hasn't taken off much yet, based on the [PR discussion](https://github.com/NixOS/nixpkgs/pull/61114).

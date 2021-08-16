From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Mon, 16 Aug 2021 13:26:53 +0000
Message-ID: <133655.rc689536359@nixpkgs.nixlore.dev>
In-Reply-To: <133655.rc689394160@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.rc689394160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689536359
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -1,36 +1,42 @@
> [...]
> +, kddockwidgets
> +, rustc-demangle
>  }:
>  
>  mkDerivation rec {
>    pname = "hotspot";
> -  version = "1.3.0";
> +  version = "unstable-2021-08-13";

@1000teslas In that case I propose to conver this PR into a `draft PR`, so that we can reuse it and your changes when the next hotspot release comes out, and so that people who need the Rust support before that release have an easy way to get it.

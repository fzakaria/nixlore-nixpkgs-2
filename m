From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Fri, 19 May 2023 06:23:33 +0000
Message-ID: <232631.rc1198589707@nixpkgs.nixlore.dev>
In-Reply-To: <232631.rc1198573535@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.rc1198573535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1198589707
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "loganalyzer";
> +  appname = "LogAnalyzer";
> +  version = "23.5.0";
> +in
> +stdenv.mkDerivation {
> +  inherit pname appname version;
> +
> +  src = fetchurl {

I didn't manage to make it build when I fetch the repo because I need to build in the `src` path and I need to fetch the submodules, so I prepared a source tar.gz file with everything I need.
Is there a way around that?

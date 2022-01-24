From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 24 Jan 2022 10:12:54 +0000
Message-ID: <99330.rc790589811@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc781503032@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc781503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r790589811
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "jdt-language-server";
> +  version = "1.5.0";
> +  timestamp = "202110191539";
> +
> +  src = fetchurl {
> +    url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
> +    sha256 = "02acc7zrn3mw39w747km8g3q6y60sg7174l0c0rsbn624zhjqjpx";

Strange, I have a different sha256: `0ll5rgd8i8wfg2zz0ciapakl66qqaw344129qj72cyiixkgjh31g`

I've been using this since around Dec 19th

From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 21:06:20 +0000
Message-ID: <100660.rc506721340@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc506130288@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc506130288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506721340
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,191 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "your-pkg";
> +  version = "0.1";
> +  name = "${pname}-${version}";
> +  src = ./.;
> +  buildInputs = [ jdk maven makeWrapper ];
> +  buildPhase = ''
> +    echo "Using repository ${repository}"

I agree I kind of like the helpful echo here.

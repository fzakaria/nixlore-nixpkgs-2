From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 21:07:07 +0000
Message-ID: <100660.rc506721622@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc506130609@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc506130609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506721622
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,191 @@
> [...]
> +# create a repository using one of the methods above
> +let repository = ....;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "your-pkg";
> +  version = "0.1";
> +  name = "${pname}-${version}";
> +  src = ./.;

Added a comment addressing it can be fetchFromGitHub or whatnot.

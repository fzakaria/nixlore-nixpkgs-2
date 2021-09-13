From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 13 Sep 2021 16:06:03 +0000
Message-ID: <136924.rc707479342@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc706661715@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc706661715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r707479342
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "python3-msrplib";
> +  version = "0.21.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "AGProjects";
> +    repo = "python3-msrplib";
> +    rev = "5bd069620d436d5a65e1c369e43cc6b88857fb9e";

This tag does not exist. It should be created, as for python3-gnutls.
I have sent a message to the developer's mailing list about several of these repos not having tags for the most recent versions, and will send them darcs patches if they accept (the GitHub repositories are mirrors of their darcs repos, I believe, and they request contributions via darcs [here](https://sipsimpleclient.org/contribute/)).

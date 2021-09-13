From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 13 Sep 2021 16:20:04 +0000
Message-ID: <136924.rc707490458@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc706661994@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc706661994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r707490458
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "python3-xcaplib";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "AGProjects";
> +    repo = "python3-xcaplib";
> +    rev = "aadeed49be31ef25cc7a4c32aa7f50fee0e79d72";

There is a tag 2.0.0 (current version), but it is missing some more recent commits that seem to have bug fixes. In my message to the developer's mailing list, I suggested that the version be incremented (and tagged) to account for those changes.

From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Mon, 19 Oct 2020 06:51:48 +0000
Message-ID: <101019.rc507511002@nixpkgs.nixlore.dev>
In-Reply-To: <101019.rc507226408@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.rc507226408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r507511002
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/netevent/default.nix b/pkgs/tools/inputmethods/netevent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "netevent";
> +  version = "20201018";
> +
> +  src = fetchFromGitHub {
> +    owner = "Blub";
> +    repo = "netevent";
> +    rev = "ddd330f0dc956a95a111c58ad10546071058e4c1";

The latest release dates from 10 years ago, which is why I'm not using it. I can ask for a release (but the goal is primarily packaging the tool), but in the mean time, i'm using the latest master branch revision.

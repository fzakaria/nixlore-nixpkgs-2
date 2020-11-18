From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-move-transition: init at 2.0.2
Date: Wed, 18 Nov 2020 05:14:50 +0000
Message-ID: <104104.rc525819795@nixpkgs.nixlore.dev>
In-Reply-To: <104104.rc525718194@nixpkgs.nixlore.dev>
References: <104104@nixpkgs.nixlore.dev> <104104.rc525718194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104104#discussion_r525819795
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-move-transition.nix b/pkgs/applications/video/obs-studio/obs-move-transition.nix
> @@ -0,0 +1,67 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "obs-move-transition";
> +  version = "2.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "exeldro";
> +    repo = "obs-move-transition";
> +    rev = "42b3e46f73d23929796a11c3c29fa294212d045d";

The author of the project doesn't seem to tag his releases anymore. The commit I locked bumped the release to 2.0.2 and the author states that the latest release is 2.0.2 on the [OBS plugin page](https://obsproject.com/forum/resources/move-transition.913/).

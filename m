From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Fri, 02 Oct 2020 15:26:26 +0000
Message-ID: <96553.rc498891877@nixpkgs.nixlore.dev>
In-Reply-To: <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r498891877
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "aribb25";
> +  version = "0.2.7";
> +
> +  src = fetchFromGitLab {
> +    domain = "code.videolan.org";
> +    owner = "videolan";
> +    repo = pname;
> +    # rev = version; FIXME: uncomment in next release

Maybe move this comment to the `version` attribute instead, where it's more likely to be seen when bumping the version. It will also show up in the GitHub diff in that case.

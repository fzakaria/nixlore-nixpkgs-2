From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Sat, 03 Oct 2020 05:24:41 +0000
Message-ID: <96553.rc499117981@nixpkgs.nixlore.dev>
In-Reply-To: <96553.rc498891877@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.rc498891877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r499117981
X-GitHub-Login: midchildan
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

Fixed.

From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Fri, 02 Oct 2020 01:49:25 +0000
Message-ID: <96553.rc498587955@nixpkgs.nixlore.dev>
In-Reply-To: <96553.rc498521969@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.rc498521969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r498587955
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.2.7";
> +
> +  src = fetchFromGitLab {
> +    domain = "code.videolan.org";
> +    owner = "videolan";
> +    repo = pname;
> +    # rev = version; FIXME: uncomment in next release
> +    rev = "1kb9crfqib0npiyjk4zb63zqlzbhqm35nz8nafsvdjd71qbd2amp"; # 0.2.7 with build fixes

You're right. Looks like the build was succeeding on my local machine because the sha256 value matched the source that was already in the Nix store.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mepo: 0.4.2 -> 0.5
Date: Tue, 06 Sep 2022 01:01:29 +0000
Message-ID: <189344.rc963172207@nixpkgs.nixlore.dev>
In-Reply-To: <189344.rc962338824@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev> <189344.rc962338824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344#discussion_r963172207
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -16,26 +16,53 @@
> [...]
> +
> +# transmits user's location without asking first
> +, geoclueSupport ? false , geoclue2
> +
> +# transmits user's location without asking first
> +, reportLocationToMozilla ? false
> +
> +, gpsdSupport ? true , gpsd

Correct: all 2^3 combinations of the three boolean flags are valid.

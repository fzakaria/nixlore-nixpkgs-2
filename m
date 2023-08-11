From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Fri, 11 Aug 2023 14:23:03 +0000
Message-ID: <245757.rc1291405322@nixpkgs.nixlore.dev>
In-Reply-To: <245757.rc1290639918@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev> <245757.rc1290639918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#discussion_r1291405322
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djenrandom/default.nix b/pkgs/tools/misc/djenrandom/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "djenrandom";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dj-on-github";
> +    repo = "djenrandom";
> +    rev = "${version}";
> +    sha256 = "sha256-r5UT8z8vvFZDffsl6CqBXuvBaZ/sl1WLxJi26CxkpAw=";

This is also changed now

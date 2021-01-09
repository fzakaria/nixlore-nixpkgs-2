From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clpm: init at 0.3.5
Date: Sat, 09 Jan 2021 23:48:31 +0000
Message-ID: <108849.rc554487298@nixpkgs.nixlore.dev>
In-Reply-To: <108849.rc554445097@nixpkgs.nixlore.dev>
References: <108849@nixpkgs.nixlore.dev> <108849.rc554445097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108849#discussion_r554487298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "clpm";
> +  version = "0.3.5";
> +
> +  src = fetchgit {
> +    rev = "v${version}";
> +    url = "https://gitlab.common-lisp.net/clpm/clpm";
> +    sha256 = "0jivnnp3z148yf4c2nzzr5whz76w5kjhsb97z2vs5maiwf79y2if";
> +    fetchSubmodules = true;

There isn't? That should be added.

You don't have network access in the all the phases so that wont work.

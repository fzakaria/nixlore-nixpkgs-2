From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmctl: init at 6.2.1
Date: Thu, 23 Dec 2021 12:00:51 +0000
Message-ID: <151779.rc774523671@nixpkgs.nixlore.dev>
In-Reply-To: <151779.rc774291503@nixpkgs.nixlore.dev>
References: <151779@nixpkgs.nixlore.dev> <151779.rc774291503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151779#discussion_r774523671
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mmctl/default.nix b/pkgs/tools/misc/mmctl/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "mmctl";
> +    rev = "v${version}";
> +    sha256 = "sha256-DhkBiczQ+4iwoufHMuy6Fn3a4q7gvkKGXTfLcUCCKis=";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  testPhase = "make test";

Yes indeed, fixed for consistency! It also did test with `testPhase` though.

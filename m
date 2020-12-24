From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-parse: init at 1.2.0
Date: Thu, 24 Dec 2020 21:54:17 +0000
Message-ID: <107506.rc548753718@nixpkgs.nixlore.dev>
In-Reply-To: <107506.rc548449849@nixpkgs.nixlore.dev>
References: <107506@nixpkgs.nixlore.dev> <107506.rc548449849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107506#discussion_r548753718
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pe-parse/default.nix b/pkgs/development/libraries/pe-parse/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "trailofbits";
> +    repo = "pe-parse";
> +    rev = "v${version}";
> +    sha256 = "1jvfjaiwddczjlx4xdhpbgwvvpycab7ix35lwp3wfy44hs6qpjqv";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +

I had some trouble building another library this way. Maybe I'll leave the single output for now as it's not big and refactor that later if needed.

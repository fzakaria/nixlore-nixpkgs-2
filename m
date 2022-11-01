From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporalite: init at 0.2.0
Date: Tue, 01 Nov 2022 11:24:29 +0000
Message-ID: <196163.rc1010328688@nixpkgs.nixlore.dev>
In-Reply-To: <196163.patch.d242221640a9@nixpkgs.nixlore.dev>
References: <196163@nixpkgs.nixlore.dev> <196163.patch.d242221640a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196163#discussion_r1010328688
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporalite/default.nix b/pkgs/applications/networking/cluster/temporalite/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-rLEkWg5LNVb7i/2IARKGuP9ugaVJA9pwYbKLm0QLmOc=";
> +  };
> +
> +  vendorSha256 = "sha256-vjuwh/HRRYfB6J49rfJxif12nYPnbBodWF9hTiGygS8=";
> +
> +  # The test suite currently involves integration tests that can't be
> +  # reproduced in Nix.
> +  doCheck = false;

Can we disable just those tests? See https://github.com/NixOS/nixpkgs/blob/2f397f1cca64859ad8897cd66a891e6d6ea3134c/pkgs/tools/text/goawk/default.nix#L19-L23 for an example

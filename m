From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 23:24:35 +0000
Message-ID: <98598.rc495630549@nixpkgs.nixlore.dev>
In-Reply-To: <98598.rc495623347@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.rc495623347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495630549
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,85 +1,115 @@
> [...]
> +
> +  buildInputs = [ makeWrapper which libxml2 cmake z3 ];
>    propagatedBuildInputs = [ cc ];
>  
> -  # Disable problematic networking tests
> -  patches = [ ./disable-tests.patch ];
> +  # Sandbox disallows network access, so disabling problematic networking tests
> +  patches = [ ./disable-tests.patch

Got it

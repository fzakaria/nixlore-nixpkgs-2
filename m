From: "luxzeitlos" <luxzeitlos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanosaur2: init at 2.1.0, nanosaur: fix build
Date: Tue, 27 Dec 2022 09:30:03 +0000
Message-ID: <207881.rc1057556575@nixpkgs.nixlore.dev>
In-Reply-To: <207881.rc1057411592@nixpkgs.nixlore.dev>
References: <207881@nixpkgs.nixlore.dev> <207881.rc1057411592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207881#discussion_r1057556575
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nanosaur2/default.nix b/pkgs/games/nanosaur2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    SDL2
> +    makeWrapper
> +  ];
> +
> +  configurePhase = ''
> +    cmake -S . -B build -DCMAKE_BUILD_TYPE=Release

Yes, I'm very much frustrated with the process, not with you, and I apologize if I made you feel this way. I now updated both Nanosaur & Nanosaur2, so both should be better. Aligning all the Pangea packages, so they are all identical for maintainabillity should *probably* be done eventually, but not here I assume.

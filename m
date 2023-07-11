From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fs2-knossos: init at 0.14.3
Date: Tue, 11 Jul 2023 20:54:06 +0000
Message-ID: <236650.rc1260270783@nixpkgs.nixlore.dev>
In-Reply-To: <236650.rc1259634082@nixpkgs.nixlore.dev>
References: <236650@nixpkgs.nixlore.dev> <236650.rc1259634082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236650#discussion_r1260270783
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fs2-knossos/default.nix b/pkgs/games/fs2-knossos/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    requests-toolbelt
> +    raven
> +    ply
> +    semantic-version
> +    token-bucket
> +    SDL2
> +    openal
> +    p7zip

One for building one for runtime use.
I don't understand why, but only putting it into `propagatedBuildInputs` isn't enough.

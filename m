From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hottext: init at 1.3
Date: Sat, 08 May 2021 11:21:47 +0000
Message-ID: <122178.rc628738397@nixpkgs.nixlore.dev>
In-Reply-To: <122178.rc628736921@nixpkgs.nixlore.dev>
References: <122178@nixpkgs.nixlore.dev> <122178.rc628736921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122178#discussion_r628738397
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/hottext/default.nix b/pkgs/tools/text/hottext/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  meta = with lib; {
> +    description = "Simple RSVP speed-reading utility";
> +    longDescription = ''
> +    '';
> +    license = licenses.unlicense;
> +    homepage = "https://git.sr.ht/~ehmry/hottext";
> +    maintainers = with maintainers; [ ehmry ];
> +    inherit (SDL2.meta) platforms;

There's no point: `SDL2` is in the inputs so `hottext` can only be built where `SDL2` can anyway.

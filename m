From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanosaur2: init at 2.1.0, nanosaur: fix build
Date: Tue, 27 Dec 2022 02:48:09 +0000
Message-ID: <207881.rc1057410405@nixpkgs.nixlore.dev>
In-Reply-To: <207881.patch.7f7626fd759b@nixpkgs.nixlore.dev>
References: <207881@nixpkgs.nixlore.dev> <207881.patch.7f7626fd759b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207881#discussion_r1057410405
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nanosaur2/default.nix b/pkgs/games/nanosaur2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      Nanosaur is a 2004 Macintosh game by Pangea Software.
> +
> +      Is a continuation of the original Nanosaur storyline, only this time you get to fly a pterodactyl who’s loaded with hi-tech weaponry.
> +    '';
> +    homepage = "https://github.com/jorio/Nanosaur2";
> +    license = with licenses; [
> +      cc-by-sa-40
> +    ];

It's just one license, so it can be a simpler:
```suggestion
    license = licenses.cc-by-sa-40;
```

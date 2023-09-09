From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gossip: init at unstable-2023-09-07 WIP
Date: Sat, 09 Sep 2023 19:15:59 +0000
Message-ID: <253717.rc1320633135@nixpkgs.nixlore.dev>
In-Reply-To: <253717.rc1320617868@nixpkgs.nixlore.dev>
References: <253717@nixpkgs.nixlore.dev> <253717.rc1320617868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253717#discussion_r1320633135
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gossip/default.nix b/pkgs/applications/networking/instant-messengers/gossip/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  buildInputs = [
> +    ffmpeg
> +    openssl
> +  ];

While you're right, that's currently not the issue. It does not build properly for Linux either. Not sure, why ofborg is reporting it does.

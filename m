From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: init at 0.5.2
Date: Fri, 22 Sep 2023 08:43:31 +0000
Message-ID: <252989.rc1334083207@nixpkgs.nixlore.dev>
In-Reply-To: <252989.patch.6e74f0d8fd48@nixpkgs.nixlore.dev>
References: <252989@nixpkgs.nixlore.dev> <252989.patch.6e74f0d8fd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252989#discussion_r1334083207
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/supersonic/default.nix b/pkgs/applications/audio/supersonic/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description =
> +      "A lightweight cross-platform desktop client for Subsonic music servers";
> +    homepage = "https://github.com/dweymouth/supersonic";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux; # Technically MacOS should be supported though

It builds on my M1, it just needs `UserNotifications`.

I'm not familiar with the actual Apple packaging process though, so I'm fine to leave it out until someone else wants to to do it.

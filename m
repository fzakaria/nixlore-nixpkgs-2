From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 23 Feb 2021 00:13:39 +0000
Message-ID: <114049.rc580684289@nixpkgs.nixlore.dev>
In-Reply-To: <114049.patch.dfca3ba25b2b@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev> <114049.patch.dfca3ba25b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r580684289
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -248,7 +248,7 @@
>      "ffmpeg" = ps: with ps; [ ha-ffmpeg ];
>      "ffmpeg_motion" = ps: with ps; [ ha-ffmpeg ];
>      "ffmpeg_noise" = ps: with ps; [ ha-ffmpeg ];
> -    "fibaro" = ps: with ps; [ ]; # missing inputs: fiblary3
> +    "fibaro" = ps: with ps; [ fiblary3 ];

Put this in a different commit, because they are about different things even if related.

(It is necessary because of future cherry-pickings and rebases.)

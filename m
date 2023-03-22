From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: init at 6.0
Date: Wed, 22 Mar 2023 15:45:29 +0000
Message-ID: <222549.c1479812178@nixpkgs.nixlore.dev>
In-Reply-To: <222549@nixpkgs.nixlore.dev>
References: <222549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222549#issuecomment-1479812178
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure which is preferable:

- fix sunshine and jellyfin-ffmpeg to no longer need the override
- keep the argument name nv-codec-headers and keep their overrides intact, then pass `nv-codec-headers = nv-codec-headers-11;` in all-packages.nix

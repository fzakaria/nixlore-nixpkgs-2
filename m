From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: init at 6.0
Date: Wed, 22 Mar 2023 17:02:37 +0000
Message-ID: <222549.c1479942181@nixpkgs.nixlore.dev>
In-Reply-To: <222549@nixpkgs.nixlore.dev>
References: <222549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222549#issuecomment-1479942181
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `jellyfin-ffmpeg` has a respective 6.0 version, which requires `nv-codec-headers-12` (thus the override will disappear). However, it breaks compatibility with Jellyfin <= 10.8.9, so we can't bump it until Jellyfin 10.8.10 or 10.9.0 comes out and is in Nixpkgs.

https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v6.0-1

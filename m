From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-music-emu: update build options
Date: Wed, 27 Sep 2023 22:42:55 +0000
Message-ID: <257729.c1738202638@nixpkgs.nixlore.dev>
In-Reply-To: <257729@nixpkgs.nixlore.dev>
References: <257729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257729#issuecomment-1738202638
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a small change, but lots of things depend on it (mostly via ffmpeg and gstreamer), so it requires rebuild of ~1000 packages. It may need to go into staging instead of master.

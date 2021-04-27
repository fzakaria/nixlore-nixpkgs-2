From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Tue, 27 Apr 2021 04:20:47 +0000
Message-ID: <120802.c827301787@nixpkgs.nixlore.dev>
In-Reply-To: <120802@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#issuecomment-827301787
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh man! Everything worked after all!

Just two annoying issues:

- `fetchFromGitHub` does not accept `hash` if it uses `fetchSubmodules` (case: ppsspp)
- `fetchpatch` does not recognize `hash`

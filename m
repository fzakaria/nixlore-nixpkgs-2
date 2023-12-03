From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: Refactor, add myself as maintainer
Date: Sun, 03 Dec 2023 21:19:31 +0000
Message-ID: <246544.c1837603676@nixpkgs.nixlore.dev>
In-Reply-To: <246544@nixpkgs.nixlore.dev>
References: <246544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246544#issuecomment-1837603676
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.1 download is not available anymore (upstream only has the latest version on their website, archive of older versions is via dropbox which is not really usable for us :frowning_face:), so this currently doesn't build. https://github.com/NixOS/nixpkgs/pull/271789 bumps to the new version, and should be backported to stable so `sunvox` isn't broken there.

Should we

- merge https://github.com/NixOS/nixpkgs/pull/271789 first, then update this PR to the new version, or
- include the bump here and not bother with a minimal bump PR, or
- include the bump here and see whichever PR finds a merger first

?

From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 2.0.6 -> 2.2.0
Date: Mon, 26 Apr 2021 18:38:37 +0000
Message-ID: <120560.c827060388@nixpkgs.nixlore.dev>
In-Reply-To: <120560@nixpkgs.nixlore.dev>
References: <120560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120560#issuecomment-827060388
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant breakages boils down to `scummvm` and `qtads` because 2.2.0 breaks ABI compatibility:

- https://github.com/scummvm/scummvm/pull/2915
- https://github.com/realnc/qtads/pull/14

These are both recently merged. Maybe just wait for new releases of these two and close this one for now? @cillianderoiste @lovek323

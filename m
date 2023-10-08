From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.{jax,jaxlib,jaxlib-bin}: 0.4.17 -> 0.4.18
Date: Sun, 08 Oct 2023 15:13:46 +0000
Message-ID: <259744.c1752051637@nixpkgs.nixlore.dev>
In-Reply-To: <259744@nixpkgs.nixlore.dev>
References: <259744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259744#issuecomment-1752051637
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken packages:
- `whisper-ctranslate2`: independant from this update (and fixed by #259780)
- `pymc` and `bambi`: also broken on `master`, independant from this update

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: fix build on darwin
Date: Mon, 15 Aug 2022 00:10:53 +0000
Message-ID: <185707.c1214480851@nixpkgs.nixlore.dev>
In-Reply-To: <185707@nixpkgs.nixlore.dev>
References: <185707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185707#issuecomment-1214480851
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smancill Fixed. The .so extension was hardcoded in `meson_post_install.py`, which will be removed anyway in GCR 4.

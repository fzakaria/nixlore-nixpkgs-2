From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nginx: Fix off-by-one in DNS resolver heap write
Date: Tue, 25 May 2021 22:31:06 +0000
Message-ID: <124433.c848311839@nixpkgs.nixlore.dev>
In-Reply-To: <124433@nixpkgs.nixlore.dev>
References: <124433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124433#issuecomment-848311839
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `fetchpatch` should work, but you might need to set `extraPrefix = '';` since it's a raw un-prefixed patch

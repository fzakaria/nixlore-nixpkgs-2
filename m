From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Thu, 22 Jun 2023 17:37:54 +0000
Message-ID: <239198.c1603065008@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-1603065008
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd strongly prefer to have the compression artifacts moved to another output (i.e. to make this opt-in).

> Most of this can be attributed to zopfli

Please elaborate why we also create zopfli artifacts in addition to gzip and brotli.

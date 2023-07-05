From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Wed, 05 Jul 2023 12:38:43 +0000
Message-ID: <239198.c1621674933@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-1621674933
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add another option, and then using symlinkJoin to create a combined document root?

Rough idea: `enableCompressedAssets`-option. Not sure if that works, but ideally one could simply do a `try_files` then which looks in `nextcloud.compressed` first and then in `nextcloud.out`.
Otherwise, you may wanna take a look at how `gitea.data-compressed` works and then adapt it accordingly here.

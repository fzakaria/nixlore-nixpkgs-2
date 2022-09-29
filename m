From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVimPlugin: don't set rtp attribute
Date: Thu, 29 Sep 2022 15:48:40 +0000
Message-ID: <193529.c1262473439@nixpkgs.nixlore.dev>
In-Reply-To: <193529@nixpkgs.nixlore.dev>
References: <193529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193529#issuecomment-1262473439
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like a fake attribute `rtp = lib.warn "planned to be removed soon etc"  "."`. I think you could target master as well. vimplugins are fast to rebuild.

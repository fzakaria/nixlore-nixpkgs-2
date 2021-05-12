From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0verkill: fix darwin build
Date: Wed, 12 May 2021 00:53:47 +0000
Message-ID: <122657.c839351620@nixpkgs.nixlore.dev>
In-Reply-To: <122657@nixpkgs.nixlore.dev>
References: <122657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122657#issuecomment-839351620
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makefile calls `gcc` directly, and darwin `stdenv` doesn't include `gcc`.

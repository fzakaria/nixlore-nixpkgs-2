From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: fix target config environment variables on 32-bit ARM
Date: Tue, 29 Sep 2020 07:19:42 +0000
Message-ID: <99066.c700502060@nixpkgs.nixlore.dev>
In-Reply-To: <99066@nixpkgs.nixlore.dev>
References: <99066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99066#issuecomment-700502060
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is looking good! Can you also add a minimal cross compilation test for this? I'd hate to have this fail silently due to other changes/refactorings. It is a corner-case after all.

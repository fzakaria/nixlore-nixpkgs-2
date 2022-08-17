From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: remove unused null checks
Date: Wed, 17 Aug 2022 14:27:08 +0000
Message-ID: <175406.c1218086017@nixpkgs.nixlore.dev>
In-Reply-To: <175406@nixpkgs.nixlore.dev>
References: <175406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175406#issuecomment-1218086017
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not unused, but help people composing their own (more minimal) systemd to not accidentally pass some dependencies as null where they're really required, no?

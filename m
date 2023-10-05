From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 17:07:11 +0000
Message-ID: <259039.c1749326147@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749326147
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `MALLOC_*` env vars explicitly, since those are legacy ways to set tunables relevant to memory allocation

@edef1c Why "legacy"? On e.g. https://www.gnu.org/software/libc/manual/html_node/Malloc-Tunable-Parameters.html it mentions nothing about them being legacy.

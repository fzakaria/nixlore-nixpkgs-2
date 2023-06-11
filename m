From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gdb: 13.1 -> 13.2
Date: Sun, 11 Jun 2023 21:30:18 +0000
Message-ID: <234798.c1586344916@nixpkgs.nixlore.dev>
In-Reply-To: <234798@nixpkgs.nixlore.dev>
References: <234798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234798#issuecomment-1586344916
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> configure: error: "--with-debuginfod was given, but libdebuginfod is missing or unusable."

I suspect it's an `elfutils` regression: https://github.com/NixOS/nixpkgs/pull/235618#issuecomment-1585872346

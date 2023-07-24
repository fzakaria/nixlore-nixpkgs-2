From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong ELF interpreter for cross-compiled PowerPC 64 big-endian
Date: Mon, 24 Jul 2023 11:55:01 +0000
Message-ID: <245162.c1647766155@nixpkgs.nixlore.dev>
In-Reply-To: <245162@nixpkgs.nixlore.dev>
References: <245162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245162#issuecomment-1647766155
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PowerPC 64-bit *little*-endian does *not* have the same issue. The ELF interpreter is correct.

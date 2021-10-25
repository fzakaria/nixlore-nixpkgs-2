From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram: move the wrapped binary to `$out/libexec` instead of leaving it in place (usually `$out/bin`)
Date: Mon, 25 Oct 2021 02:40:22 +0000
Message-ID: <142674.c950476020@nixpkgs.nixlore.dev>
In-Reply-To: <142674@nixpkgs.nixlore.dev>
References: <142674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142674#issuecomment-950476020
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can cause problems for executables that try to detect their own directories.

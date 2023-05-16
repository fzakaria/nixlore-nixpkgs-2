From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl, tk: 8.6.11 -> 8.6.13
Date: Tue, 16 May 2023 12:35:00 +0000
Message-ID: <223377.c1549579218@nixpkgs.nixlore.dev>
In-Reply-To: <223377@nixpkgs.nixlore.dev>
References: <223377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223377#issuecomment-1549579218
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I'm confused, there is an easy fix: `--set TK_LIBRARY ${tk}/lib/${tk.libPrefix}`...

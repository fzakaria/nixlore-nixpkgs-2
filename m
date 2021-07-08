From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim compiles against Lua 5.1 instead of luajit on aarch64-darwin
Date: Thu, 08 Jul 2021 13:53:09 +0000
Message-ID: <128959.c876458506@nixpkgs.nixlore.dev>
In-Reply-To: <128959@nixpkgs.nixlore.dev>
References: <128959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128959#issuecomment-876458506
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fixed in #129543

#129543 switched back to using Lua 5.1 due to #129099 
I think this issue should be reopened. @Mic92 
Especially due to
> Main issue is that lots of nvim plugins require luajit and don't work with lua 5.1

from the OP

Also see my comment above https://github.com/NixOS/nixpkgs/issues/128959#issuecomment-875664186

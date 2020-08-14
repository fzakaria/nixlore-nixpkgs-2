From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix build on Darwin
Date: Fri, 14 Aug 2020 16:12:28 +0000
Message-ID: <95364.c674149345@nixpkgs.nixlore.dev>
In-Reply-To: <95364@nixpkgs.nixlore.dev>
References: <95364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95364#issuecomment-674149345
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `lua = lua52` not `luajit`.

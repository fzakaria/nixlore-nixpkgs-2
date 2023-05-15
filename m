From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlang: update to latest
Date: Mon, 15 May 2023 13:45:11 +0000
Message-ID: <231959.c1547887612@nixpkgs.nixlore.dev>
In-Reply-To: <231959@nixpkgs.nixlore.dev>
References: <231959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231959#issuecomment-1547887612
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried modifying the CFLAGS but that didn't work. The missing header file is in glibc, I just don't know how to pass that to the tcc compilation process.
I've opened an issue on vlang https://github.com/vlang/v/issues/18183

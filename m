From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libressl: netcat doesn't work on macos
Date: Mon, 09 Aug 2021 13:25:32 +0000
Message-ID: <101601.c895220873@nixpkgs.nixlore.dev>
In-Reply-To: <101601@nixpkgs.nixlore.dev>
References: <101601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101601#issuecomment-895220873
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and I tried a naive switch of the `SOCK_CLOEXEC`/`SOCK_NONBLOCK` bits the other day (up to.. `0x4000000` and `0x2000000` i think?) and it didn't seem to work.

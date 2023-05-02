From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audiotube 23.04 broken
Date: Tue, 02 May 2023 08:25:09 +0000
Message-ID: <228179.c1531074541@nixpkgs.nixlore.dev>
In-Reply-To: <228179@nixpkgs.nixlore.dev>
References: <228179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228179#issuecomment-1531074541
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the 3.10 python source code for `_ssl.c` suggests that it has to something to do with the TLS version.

https://github.com/python/cpython/blob/e277266a926a9037d39f1af7751050012f7f1998/Modules/_ssl.c#L3063

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tintin failing to build on darwin
Date: Fri, 23 Oct 2020 02:00:03 +0000
Message-ID: <90273.c714859480@nixpkgs.nixlore.dev>
In-Reply-To: <90273@nixpkgs.nixlore.dev>
References: <90273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90273#issuecomment-714859480
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell the _open_memstream is available in libsystem_c only starting macOS 10.14.

Perhaps tintin can be patched to work with some independent implementations
* https://www.piumarta.com/software/memstream/
* https://github.com/tmm1/fmemopen

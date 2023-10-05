From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-odbc: fix build with clang 16 on Darwin
Date: Thu, 05 Oct 2023 14:21:46 +0000
Message-ID: <253532.c1749010960@nixpkgs.nixlore.dev>
In-Reply-To: <253532@nixpkgs.nixlore.dev>
References: <253532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253532#issuecomment-1749010960
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The errors I get before this commit include the functions `lseek, read, write` and `close` in addition to `sleep`. I assume this is expected?

If they’re from the vendored zlib, they’re expected.

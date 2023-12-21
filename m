From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Thu, 21 Dec 2023 23:29:27 +0000
Message-ID: <252015.c1867049270@nixpkgs.nixlore.dev>
In-Reply-To: <252015@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#issuecomment-1867049270
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`_lldb.cpython-311-darwin.so -> ../../../liblldb.dylib` is a working relative symlink.

`lldb-argdumper -> ../../../../bin/lldb-argdumper` is not, however, but it is broken for all version of LLDB in nixpkgs...

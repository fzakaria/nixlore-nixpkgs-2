From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Tue, 19 Oct 2021 14:48:49 +0000
Message-ID: <142209.c946801862@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#issuecomment-946801862
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I pushed a fix to the syntax error on `mgl`. The failing `lispPackages` builds are now `iolib`, `dbus`, `nyxt`, and `mgl.` I'll troubleshoot when I have a chance and meanwhile the log is at https://gist.github.com/lukego/195feb701abe5996441119149f6cc01b.

Hmmm. OK, so `iolib` seems to have gained a new test that defaults to resolving a host on the public internet… https://github.com/sionescu/iolib

Sounds like we either need to drop those tests, or replace the address in the test (and compile and run the echo server)

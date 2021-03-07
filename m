From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross: regression with armv7 pkgsStatic (error: C compiler cannot create executables)
Date: Sun, 07 Mar 2021 04:19:16 +0000
Message-ID: <114953.c792200741@nixpkgs.nixlore.dev>
In-Reply-To: <114953@nixpkgs.nixlore.dev>
References: <114953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114953#issuecomment-792200741
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr Speaking of musl, shouldn't pkgsStatic set `isMusl = true`? Could that be the actual issue at hand?

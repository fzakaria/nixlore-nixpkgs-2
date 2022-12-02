From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Restore libxcrypt CFLAGS and LIBS in configureFlags
Date: Fri, 02 Dec 2022 22:56:37 +0000
Message-ID: <204180.c1335940436@nixpkgs.nixlore.dev>
In-Reply-To: <204180@nixpkgs.nixlore.dev>
References: <204180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204180#issuecomment-1335940436
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just my 16-cpu desktop :) I use `contentAddressedByDefault = true` (and a few other speedup hacks) for `staging` checkout to avoid/speedup mostly no-op rebuilds.

Usually when the error comes up on this hacked setup I check the package failure on vanilla `staging`. For a single package it does not take much time to verify.

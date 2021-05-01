From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subversion: 1.12.2 -> 1.14.1
Date: Sat, 01 May 2021 23:08:06 +0000
Message-ID: <120731.c830707036@nixpkgs.nixlore.dev>
In-Reply-To: <120731@nixpkgs.nixlore.dev>
References: <120731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120731#issuecomment-830707036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the error on Linux using `nix-build -E "with import ./. { }; py3c.override { stdenv = clangStdenv; }"`.

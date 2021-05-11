From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm*Packages: fix output selection (lib.get*)
Date: Tue, 11 May 2021 15:27:26 +0000
Message-ID: <122554.c838680660@nixpkgs.nixlore.dev>
In-Reply-To: <122554@nixpkgs.nixlore.dev>
References: <122554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122554#issuecomment-838680660
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think `buildInputs`'s `lib.getDev` is going to be causing the mass rebuild. But clever idea.

It might also help to do `out` and `bin` instead of `out` and `lib`: i.e. just make it a library by default.

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of extra-utils (in stage-1) fails
Date: Wed, 30 Nov 2022 18:33:07 +0000
Message-ID: <203780.c1332575234@nixpkgs.nixlore.dev>
In-Reply-To: <203780@nixpkgs.nixlore.dev>
References: <203780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203780#issuecomment-1332575234
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> patching /nix/store/g13rzqqimgclvzb1414l8877k4qa7c9d-extra-utils/lib/libext2fs.so.2...
> patchelf: missing ELF header

That looks odd. Can you extract that file and check if it's an `ELF` by running `file` on it? `--keep-failed` is probably the simplest way to get to it.

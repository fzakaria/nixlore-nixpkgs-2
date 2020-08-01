From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: Add infrastructure for native-comp
Date: Sat, 01 Aug 2020 02:39:01 +0000
Message-ID: <93716.c667455866@nixpkgs.nixlore.dev>
In-Reply-To: <93716@nixpkgs.nixlore.dev>
References: <93716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93716#issuecomment-667455866
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanrelf I'm sorry, I didn't manage to make any progress. There's the `.libc` change that was pointed out on the commit; but so far, I'm failing to compile a `libgccjit`. I got the error message "symbols referenced by indirect symbol table entries that can't be stripped" building that library, which apparently means you have to run `strip -x` on macOS... but I couldn't find out where to hook that in.

Maybe we ought to report one or two other issues about Darwin builds there. /:

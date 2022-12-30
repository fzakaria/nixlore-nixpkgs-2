From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Fri, 30 Dec 2022 00:03:03 +0000
Message-ID: <207893.c1367645349@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#issuecomment-1367645349
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting approach - might be worth sharing the ideas with the GNU libc or musl mailing list.
Maybe there's an idea here worth expanding to the linking specification.

Can you show using `readelf -x .secion-name` to demonstrate the output.

here's a real question:
If we are willing to patch the dynamic loader (ldso) -- why even put all this information into the single executable and have to muck with patchelf?

This is the question I keep asking. We need to challenge the notion that we must even have a single binary.

Very cool PR -- been enjoying following along your debugging adventures :)

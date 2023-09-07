From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Thu, 07 Sep 2023 08:11:04 +0000
Message-ID: <253713.c1709676954@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1709676954
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet another example is future transition to 64-bit `time_t` where would would need to rebuild `bootstrapFiles` a few more times as individual upstream packages are switching to 64-bit `time_t` internally:
- https://www.gnu.org/software/libc/manual/html_node/64_002dbit-time-symbol-handling.html

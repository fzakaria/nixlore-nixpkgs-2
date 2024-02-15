From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to access clang tools in clangStdenv
Date: Thu, 15 Feb 2024 19:59:18 +0000
Message-ID: <214945.c1947186597@nixpkgs.nixlore.dev>
In-Reply-To: <214945@nixpkgs.nixlore.dev>
References: <214945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214945#issuecomment-1947186597
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also affected by this issue. Unwrapped clang tooling should only be provided when we specifically use `clang-tools-unwrapped` or something like that.

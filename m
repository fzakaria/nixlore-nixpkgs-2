From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvisor: Depends on Go 1.14
Date: Fri, 21 May 2021 02:40:42 +0000
Message-ID: <123601.c845610224@nixpkgs.nixlore.dev>
In-Reply-To: <123601@nixpkgs.nixlore.dev>
References: <123601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123601#issuecomment-845610224
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I don't have the time right now to fix the build, but... gvisor now publishes a "go" branch which doesn't use Bazel and simply has everything pre-generated and buildable with the Go tooling:
https://github.com/google/gvisor/tree/go

If someone wanted to take a pass at converting the derivation to use `buildGoModule` / `buildGoPackage`, I'd happily review / provide feedback on that PR!

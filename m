From: "alloveras" <alloveras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_6: 6.0.0-pre.20220720.3 -> 6.0.0
Date: Tue, 20 Dec 2022 21:29:28 +0000
Message-ID: <206934.c1360296236@nixpkgs.nixlore.dev>
In-Reply-To: <206934@nixpkgs.nixlore.dev>
References: <206934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206934#issuecomment-1360296236
X-GitHub-Login: alloveras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested building locally in a MacBook Pro 13" M1 and I am not able to reproduce the issues I see in CI. I presume the CI boxes are recycled very often and, even if sandbox is not possible in MacOS, they may not have everything my local machine has for the build to complete successfully 😢 

I'd really appreciate some help or guidance on how to proceed. If I understand it correctly, the `bazel_6` package builds correctly and what fails to build are some of the `bazel-test*` packages along with `bazel-watcher`?? 🤔

From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test under clang
Date: Sun, 27 Aug 2023 08:05:42 +0000
Message-ID: <248537.c1694600803@nixpkgs.nixlore.dev>
In-Reply-To: <248537@nixpkgs.nixlore.dev>
References: <248537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248537#issuecomment-1694600803
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is the best way to disable the tests, but it suffices to skip them locally on my aarch64-darwin machine: https://github.com/NixOS/nixpkgs/pull/251729. I'm happy to iterate on this to make this better moving forward!

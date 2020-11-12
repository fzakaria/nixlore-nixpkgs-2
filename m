From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add MinGW-w64 support
Date: Thu, 12 Nov 2020 22:52:57 +0000
Message-ID: <103358.c726390248@nixpkgs.nixlore.dev>
In-Reply-To: <103358@nixpkgs.nixlore.dev>
References: <103358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103358#issuecomment-726390248
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik Ok sounds good. I've renamed all instances of `mingwW64` -> `mingw`, but I wasn't quite sure how to approach asserting the GCC packages for `mingwSupport` since they're passed through an array. We don't currently assert any other packages based on the `supportFlags`, so do you think the PR is fine as it is?

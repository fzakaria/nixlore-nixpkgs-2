From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Wed, 20 Jan 2021 02:50:52 +0000
Message-ID: <110060.c763292045@nixpkgs.nixlore.dev>
In-Reply-To: <110060@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#issuecomment-763292045
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've wondered a bit about this as I write a few packages. I'm a bit pleased to see order-by-usage suggested--because it should be formatter/linter-enforceable.

On the other hand, it's also common to interleave comments; I'm less sure if a formatter can just optimistically move the preceding comment, if any, any time it reorders arguments? :)

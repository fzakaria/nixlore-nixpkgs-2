From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 91: busybox-1.31.1: 1 advisory [8.1]
Date: Sun, 09 Aug 2020 11:27:45 +0000
Message-ID: <94722.c671040215@nixpkgs.nixlore.dev>
In-Reply-To: <94722@nixpkgs.nixlore.dev>
References: <94722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94722#issuecomment-671040215
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think they enable it with the `-verify_return_error` option.

I missed the `!` in the if condition. Now it makes more sense. We can cherry-pick this commit.

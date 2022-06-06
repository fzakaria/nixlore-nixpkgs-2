From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: fix udev rule generation
Date: Mon, 06 Jun 2022 16:21:58 +0000
Message-ID: <176412.c1147635849@nixpkgs.nixlore.dev>
In-Reply-To: <176412@nixpkgs.nixlore.dev>
References: <176412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176412#issuecomment-1147635849
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 176412` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 9 packages marked as broken and skipped:
> 2 packages failed to build:
> 3 packages built:

Thanks for running this on darwin. I checked the specific package on x86_64-linux via `nixpkgs-review pr -p perl532Packages.ImageSane --checkout commit 176412` and can't reproduce this for linux. As I have no darwin based device on hand, I am unable to investigate why the tests fail.
Any suggestions on how to proceed here? Maybe keep the old behavior for darwin?

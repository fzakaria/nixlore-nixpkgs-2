From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.69.0.77 -> 8.75.0.140
Date: Sat, 04 Sep 2021 03:36:11 +0000
Message-ID: <136292.c912900341@nixpkgs.nixlore.dev>
In-Reply-To: <136292@nixpkgs.nixlore.dev>
References: <136292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136292#issuecomment-912900341
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies if this is the wrong way to ask, but will this change be made available in 21.05? Skype is broken for me on that branch currently.

@philipstears This PR is not intended to perform a fix build actually, so simply cherry-pick this probably won't help as the issue you encountered will likely to reproduce on 8.75.0.140 (I guess). Is it not able to build or not able to launch, can you provide some logs for that? Tested on a 21.05 VM, and the 8.69.0.77 skype builds and runs for me so i am not sure.

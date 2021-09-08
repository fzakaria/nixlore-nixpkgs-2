From: "bitonic" <bitonic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica stuck on initialization
Date: Wed, 08 Sep 2021 14:53:39 +0000
Message-ID: <135068.c915310603@nixpkgs.nixlore.dev>
In-Reply-To: <135068@nixpkgs.nixlore.dev>
References: <135068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135068#issuecomment-915310603
X-GitHub-Login: bitonic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case `uname` was actually a red herring, and installing `coreutils` made the problem go away. I got the clue from this issue: https://github.com/NixOS/nixpkgs/issues/29064#issuecomment-332485174 .

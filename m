From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg segfaulting on login (after greeter) with nvidia drivers
Date: Wed, 18 Jan 2023 13:39:34 +0000
Message-ID: <206663.c1387090785@nixpkgs.nixlore.dev>
In-Reply-To: <206663@nixpkgs.nixlore.dev>
References: <206663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206663#issuecomment-1387090785
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should probably mention here that since adding the patch on my system, Xorg has been leaking memory at a rate of about 580 MiB/day. Other than the memory leak, I have no problems, but it does indicate that the patch may not be a complete solution.

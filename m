From: "yrichardcrak" <yrichardcrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ssm-agent
Date: Tue, 28 Mar 2023 18:53:55 +0000
Message-ID: <221717.c1487444543@nixpkgs.nixlore.dev>
In-Reply-To: <221717@nixpkgs.nixlore.dev>
References: <221717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221717#issuecomment-1487444543
X-GitHub-Login: yrichardcrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I created this issue I did not know where to find the maintainers but I found that so I will tag them here.

@copumpkin @manveru
Any ideas why this would build and work on hydra but not on a freshly booted NixOS ami found on AWS?
How can I troubleshoot this further?

Tried two different AMIs with same results. Made zero modifications to my configuration before attempting to enable the ssm agent. I've tried nixos-stable, and unstable, and made sure I was on the latest updates and yet same results..

NixOS-21.11.333823.96b4157790f-x86_64-linux
ami-099756bfda4540da0
and
NixOS-22.11.466.596a8e828c5-x86_64-linux
ami-0508167db03652cc4

Thanks!

From: "daristo" <daristo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Mon, 23 May 2022 12:21:45 +0000
Message-ID: <172660.c1134605822@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1134605822
X-GitHub-Login: daristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to try out this PR, but found out that the open drivers only work for Turing and Ampere cards (GTX 1650 and above plus all of the RTX cards). With my GTX 1080 my desktop environment fails to launch and dmesg says that the card is not supported.
> 
> Those cards are supported because because they have a GPU System Processor (GSP) on board to do parts of the hardware initialization, so this driver likely really cannot work for older cards.
> 
> EDIT: Just adding this info here so others can determine if they can test this PR with their GPU.

They can try the beta driver still. It has the the new VK extensions (you can try by using obs-vkcapture for example).

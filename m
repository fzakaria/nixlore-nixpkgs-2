From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Wed, 22 Dec 2021 17:53:17 +0000
Message-ID: <148186.c999761174@nixpkgs.nixlore.dev>
In-Reply-To: <148186@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#issuecomment-999761174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like I should have seen this the first time, but there's quite some duplication between this and the qemu-vm module used for testing. That seems like the most important thing to improve upon, to keep it maintainable and not confuse the duplicate options.

I try to get things unstuck every now and then, but sometimes something falls through the cracks. I'm doing this on my own time, but nonetheless, apologies for the wait.

On the other hand, don't wait for me! I can recommend anyone to ask questions, to explore the code ("grep" is the best thing) and to try to review others' code. (unsolicited advance I guess, that I am in no position to give because I don't really know you, but use to your advantage :v: )

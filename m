From: "lucaato" <lucaato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Thu, 30 May 2024 08:47:02 +0000
Message-ID: <249388.c2139064897@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-2139064897
X-GitHub-Login: lucaato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm encountering a very similar problem that is almost certainly caused by a recent update to NixOS 23.11's channel, possibly in AMD microcode, but we'll see if anyone has other ideas.

Hi @chiefnoah, I had the same problem after my last update of the flake inputs on nixpkgs unstable. 
I solved it by downgrading the kernel. Could you try doing the same ? After the update I was on kernel version `6.6.31`, i downgraded to `6.6.28` and now i can correctly shutdown the system.
If it works for you too we can stop necropostings :smiley: and open a proper issue.
I do not have any more info about the issue because it hangs after stopping the journal so i can't read any logs there.

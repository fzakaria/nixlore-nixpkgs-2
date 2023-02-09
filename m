From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: Remove the Python 2 dependency
Date: Thu, 09 Feb 2023 15:03:19 +0000
Message-ID: <215412.c1424331807@nixpkgs.nixlore.dev>
In-Reply-To: <215412@nixpkgs.nixlore.dev>
References: <215412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215412#issuecomment-1424331807
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can we remove the null fallbacks?
> 
> I have no idea, sorry. I'm not very familiar with the kernel headers build requirements nor with the motivation behind the current nix expression.

To be a little more explicit here - I don't plan to put in the additional effort to understand whether these changes make sense or not.  I need cross-compilation to aarch64-android to work and I am more than happy to help with that but I don't have motivation to make general cleanups to nixpkgs systems I don't really understand.

Since the Python removal fixes cross-compilation and seems unrelated to other linuxHeaders cleanups, I hope this PR can be merged and other cleanups can be deferred to a follow-up.

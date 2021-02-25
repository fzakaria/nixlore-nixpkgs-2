From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Thu, 25 Feb 2021 00:43:47 +0000
Message-ID: <114049.c785492014@nixpkgs.nixlore.dev>
In-Reply-To: <114049@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#issuecomment-785492014
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you request tags upstream?
> 
> The upstream repo doesn't have Issues enabled :) It looks like the tests have problems, I will see if I can fix any of them and raise a PR, and ask about tags in that PR too.

It seemed worth putting some effort in since I have a sizeable dependency on this library, so I fixed the tests: https://github.com/pbalogh77/fiblary/pull/2.  They all now pass from the nix package too if I refer to my branch, so hopefully we can get this merged upstream.  Unfortunately it doesn't look like upstream has any CI so the tests had rotted quite badly.  I also asked about tags in the same PR.

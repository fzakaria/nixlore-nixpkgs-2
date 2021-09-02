From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs profile apply hangs after some unclean shutdowns.
Date: Thu, 02 Sep 2021 13:27:20 +0000
Message-ID: <135684.c911682503@nixpkgs.nixlore.dev>
In-Reply-To: <135684@nixpkgs.nixlore.dev>
References: <135684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135684#issuecomment-911682503
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround. Run `ipfs --timeout=1s -D daemon` then you can apply profiles again. It sounds like sometimes the daemon isn't shutting down cleanly or something. I think the daemon was sometime hung and had to be killed so maybe that is the problem.

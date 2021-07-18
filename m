From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_16-bin: 1.6.1 -> 1.6.2
Date: Sun, 18 Jul 2021 00:51:08 +0000
Message-ID: <130458.c881979908@nixpkgs.nixlore.dev>
In-Reply-To: <130458@nixpkgs.nixlore.dev>
References: <130458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130458#issuecomment-881979908
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat 17 Jul 2021, Sandro wrote:
> 
> > **Question**: As v1.6.1 is now unsupported, should this be backported to 21.05?
> 
> Are there security fixes?

I have gone over the set of patches twice and do not believe that there are any explicit security patches in there. However, my concern is not so much with the package itself but rather that given that v1.6.1 is now end of life, it means that the Julia package ecosystem and their thousands of individual package authors could in good conscience drop support and introduce security issues for our users this way. Then again, we could argue that vulnerability tracking is strictly speaking something that should be handled upstream and not by us. But, another part of me says that v1.6.2 is only a set of bug fixes and should not break code, so from that perspective it is highly unlikely to be disruptive to our users and to be a strict upgrade in terms of security.

Thoughts? If someone has some general knowledge about handling end-of-life software in Nixpkgs that would be greatly appreciated.

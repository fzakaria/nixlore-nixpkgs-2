From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-08-18
Date: Wed, 18 Aug 2021 21:17:26 +0000
Message-ID: <134692.c901436427@nixpkgs.nixlore.dev>
In-Reply-To: <134692@nixpkgs.nixlore.dev>
References: <134692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134692#issuecomment-901436427
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Understand that the hardened packages in Nixpkgs depend on the normal Linux packages, so they are almost always broken because hardened is almost always more than a week out of date. Now, in addition, the updater is broken as well.
> 
> There has been an informal policy to block all updates to normal Linux in order to prevent hardened from breaking, but I think that is really harmful.

Ok. This is indeed problematic. We should disable hardened kernels mark as broke/insecure until this is fixed.

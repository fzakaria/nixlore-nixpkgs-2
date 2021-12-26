From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: set 9p msize to 128K
Date: Sun, 26 Dec 2021 08:12:49 +0000
Message-ID: <151058.c1001123021@nixpkgs.nixlore.dev>
In-Reply-To: <151058@nixpkgs.nixlore.dev>
References: <151058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151058#issuecomment-1001123021
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI there was a debacle earlier about this See these prs https://github.com/NixOS/nixpkgs/pulls?q=msize [#142577 (comment)](https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-974643080)
> 
> Seems that it at least didnt make anything fail this time for some reason

I don't think this is because of msize but because we increased the memory for VMs? https://github.com/NixOS/nixpkgs/pull/147212/commits/6d94c4ae5c09c617afa4cb9b560277200c0f00d0

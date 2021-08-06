From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 21.05
Date: Fri, 06 Aug 2021 03:19:33 +0000
Message-ID: <132840.c893971982@nixpkgs.nixlore.dev>
In-Reply-To: <132840@nixpkgs.nixlore.dev>
References: <132840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132840#issuecomment-893971982
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe kernel releases are always backported (? or at least that's what I would expect). Due to the nature of the proprietary driver, it isn't possible to guarantee that it'll always be compatible.

I think other distros just patch the driver most of the time if it's broken since it usually isn't that serious of a break. 

Back when I was tracking the NVIDIA driver on master I found that this website, http://rglinuxtech.com, generally had a good cross-reference to any build problems.

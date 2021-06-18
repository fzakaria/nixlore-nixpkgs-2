From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should the `libvirtd` group actually be `libvirt` ?
Date: Fri, 18 Jun 2021 14:31:37 +0000
Message-ID: <127356.c864082139@nixpkgs.nixlore.dev>
In-Reply-To: <127356@nixpkgs.nixlore.dev>
References: <127356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127356#issuecomment-864082139
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through the logs, and it looks like it was @bjornfor who added the `libvirtd` group all the way back in 2013 in commits f7d11af98a2a27db655aa2f368099ea34d91ecb7 and 7e7a153cd6d9685488b7a9ae33b8ee8e0a431e72. Ubuntu used to call the group "libvirtd" back then too, but they changed the name in 2016 to "libvirt" according to [this](https://askubuntu.com/a/1102164) StackExchange answer.

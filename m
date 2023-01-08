From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Sun, 08 Jan 2023 13:17:38 +0000
Message-ID: <102962.c1374834164@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-1374834164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So let's remove the implicit merging. Composition of focused functions is good.

`contents = <list>` can be deprecated. It will force users to make their own choice for how to "install" those contents into the root of the container.

If you're looking for a high level interface that just does the right thing for you, I suggest going proper high level, with something like
 - https://github.com/NixOS/nixpkgs/pull/148456

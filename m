From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: fix /dev/nvidia* devices minors
Date: Sat, 30 Apr 2022 21:49:19 +0000
Message-ID: <170695.c1114059362@nixpkgs.nixlore.dev>
In-Reply-To: <170695@nixpkgs.nixlore.dev>
References: <170695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170695#issuecomment-1114059362
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very comfortable backporting this to stable release, because it is, in fact, breaking change, that can activate NVidia GPU on someone's host. My guess is that backporting this in a non-breaking manner (via separate option) is too much of a hassle, especially considering release schedule for 22.05.

However, if someone from the NixOS members think that it will be appropriate to backport these changes (as is or with additional work to make them non-breaking), I'm down to help with this.

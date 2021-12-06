From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Mon, 06 Dec 2021 19:33:44 +0000
Message-ID: <148637.c987116446@nixpkgs.nixlore.dev>
In-Reply-To: <148637@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#issuecomment-987116446
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Added systemd back-end and tested with both.
> 
> can you add a nixos test for the testing you've done as well? would be nice to ensure this keeps working even when other things are changed. apart from that, looks good to me 👍

I've now added a gre test case which uses a GRE tunnel to get layer2 packets across VLANs.  Hope that's okay!

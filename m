From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Wed, 12 Jun 2024 14:52:59 +0000
Message-ID: <109389.c2163248163@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-2163248163
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this today at work and I'm the maintainer of the AWS image. I suggest we switch the image over to using networkd networking.  I want to push in general for `networking.useNetworkd` to be the default for next release

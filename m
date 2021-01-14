From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Thu, 14 Jan 2021 18:31:39 +0000
Message-ID: <109389.c760387902@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-760387902
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect that it will also break time sync with the host machine:

https://github.com/NixOS/nixpkgs/blob/e1ac6eba349b3cb9d94566e0be9fca7a41c9c7fc/nixos/modules/virtualisation/amazon-image.nix#L150-L151

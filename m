From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-20.09 AMI ignores user-data
Date: Mon, 08 Feb 2021 09:38:19 +0000
Message-ID: <112354.c775010454@nixpkgs.nixlore.dev>
In-Reply-To: <112354@nixpkgs.nixlore.dev>
References: <112354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112354#issuecomment-775010454
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That AMI doesn't seem to be one of the official NixOS AMIs. The AMIs are listed in [nixos/modules/virtualisation/ec2-amis.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/ec2-amis.nix#L338), which lists `ami-0a2cce52b42daccc8` (owned by `080433136561`).

For comparison, the mentioned AMI is owned by `341718127296`.

From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Mon, 17 Jan 2022 22:50:02 +0000
Message-ID: <155426.c1014935904@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#issuecomment-1014935904
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also should be mentioned that in order to boot properly, as in the guide, the boot kernel must be set to "GRUB2" in the Linode boot configuration, with all boot helpers disabled. I'm not really sure where to mention that though, if at all, since it is kind of out-of-scope of the image itself.

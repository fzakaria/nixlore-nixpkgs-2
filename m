From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Wed, 20 Sep 2023 15:41:51 +0000
Message-ID: <256307.c1727978944@nixpkgs.nixlore.dev>
In-Reply-To: <256307@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#issuecomment-1727978944
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that opentofu can be packaged with terraform.overrideAttrs ...? That way, maintainers don't have to review hundreds of lines of code.

The expectation I have is that opentofu is going to diverge from Terraform in a way that means the overrides added would end up making more sense as  a new package/splitting off. I'm not against merging the two but I'm a little cautious about this.

> Probably tag some of them in this PR?

I left a comment in the associated issue that should hopefully reach their inboxes, but I may as well pull them in here as well @marsam @zowoq @techknowlogick

> Use version = "unstable-2023-XX-XX", according to [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?rgh-link-date=2023-09-20T15%3A30%3A56Z#package-naming).

Done! :)

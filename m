From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/networkmanager:_make_basePackages_configu?= =?utf-8?q?rable,_rename_packages=E2=80=A6?=
Date: Thu, 17 Mar 2022 22:56:37 +0000
Message-ID: <140666.c1071741396@nixpkgs.nixlore.dev>
In-Reply-To: <140666@nixpkgs.nixlore.dev>
References: <140666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140666#issuecomment-1071741396
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't this be an attrset? That way you can override specific packages.
> 
> That would be nice but I have not seen any standard for this to emerge so far. I think @Infinisil was considering one?

There's no established standard, but I think this is a good case where making this an attribute set is very beneficial. This way users can not only override plugins, but also remove them (by setting the attribute to `null`).

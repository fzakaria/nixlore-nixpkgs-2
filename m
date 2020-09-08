From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: wrap in separate derivation, fixes #97250
Date: Tue, 08 Sep 2020 00:39:58 +0000
Message-ID: <97388.r483734359@nixpkgs.nixlore.dev>
In-Reply-To: <97388@nixpkgs.nixlore.dev>
References: <97388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97388#pullrequestreview-483734359
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is a useful change. I would say that the solution proposed in https://github.com/NixOS/nixpkgs/issues/97250#issuecomment-687728607 is more than appropriate given that we don't allow for plugins themselves to be installed declaratively. I would like to also propose to simply add `pythonPackages.requests` to blender wrapper unconditionally.

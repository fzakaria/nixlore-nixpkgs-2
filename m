From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.cfn-lint: fix importlib-resources version bounds
Date: Fri, 11 Sep 2020 14:02:59 +0000
Message-ID: <97762.c691113915@nixpkgs.nixlore.dev>
In-Reply-To: <97762@nixpkgs.nixlore.dev>
References: <97762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97762#issuecomment-691113915
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this package being disabled? What's failing? From looking at upstream, it supports ``py27``: https://github.com/aws-cloudformation/cfn-python-lint/blob/027091757862c3d88cb02a264200cfeefdb3a156/setup.py#L59

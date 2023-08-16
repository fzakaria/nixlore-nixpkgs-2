From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: install UnattendedTemplates
Date: Wed, 16 Aug 2023 08:09:20 +0000
Message-ID: <249376.c1680156569@nixpkgs.nixlore.dev>
In-Reply-To: <249376@nixpkgs.nixlore.dev>
References: <249376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249376#issuecomment-1680156569
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build:

These are also failing on the base branch.

I.e. build error `/build/virtualbox-7.0.10-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1570:40: error: implicit declaration of function 'skb_gso_segment'; did you mean 'skb_gso_reset'? [-Werror=implicit-function-declaration]`.

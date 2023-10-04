From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: use `fetchgit`
Date: Wed, 04 Oct 2023 13:55:39 +0000
Message-ID: <258281.c1746931135@nixpkgs.nixlore.dev>
In-Reply-To: <258281@nixpkgs.nixlore.dev>
References: <258281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258281#issuecomment-1746931135
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the `composer.lock` had been excluded in composer's [`.gitattributes`](https://github.com/composer/composer/commit/0e05c2c68a243799be31485ec17c47b991db7da3#diff-618cd5b83d62060ba3d027e314a21ceaf75d36067ff820db126642944145393eR22). Maybe open a PR in composer to fix that?

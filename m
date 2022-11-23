From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pip: make package reproducible
Date: Wed, 23 Nov 2022 16:06:50 +0000
Message-ID: <202536.c1325312676@nixpkgs.nixlore.dev>
In-Reply-To: <202536@nixpkgs.nixlore.dev>
References: <202536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202536#issuecomment-1325312676
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do these also exist in bootstrapped-pip? Otherwise, this change looks good to me.

They do, I've reused the `postPatch` from pip in this one too.

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-all: init a package to build all Jupyter kernels
Date: Thu, 24 Aug 2023 03:23:58 +0000
Message-ID: <247428.c1690935059@nixpkgs.nixlore.dev>
In-Reply-To: <247428@nixpkgs.nixlore.dev>
References: <247428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247428#issuecomment-1690935059
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary function of jupyter-all is a kernel test, isn't it?
If so, it would be better to implement it as a test (nixosTest?) rather than a package, IMO.

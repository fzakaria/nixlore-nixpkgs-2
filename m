From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Wed, 17 Feb 2021 00:07:15 +0000
Message-ID: <113295.c780198973@nixpkgs.nixlore.dev>
In-Reply-To: <113295@nixpkgs.nixlore.dev>
References: <113295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295#issuecomment-780198973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about ``AR=${stdenv.cc.targetPrefix}ar``, ``${stdenv.cc.targetPrefix}strip``, ``${stdenv.cc.targetPrefix}ranlib``  ?

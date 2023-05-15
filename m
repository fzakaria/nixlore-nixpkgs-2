From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.26.4+k3s1 -> 1.27.1+k3s1
Date: Mon, 15 May 2023 07:48:31 +0000
Message-ID: <231342.r1425959844@nixpkgs.nixlore.dev>
In-Reply-To: <231342@nixpkgs.nixlore.dev>
References: <231342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231342#pullrequestreview-1425959844
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not OK.

It seems it's time to abstract the build, so 1.26 and 1.27 can be built with the same derivation but different params.

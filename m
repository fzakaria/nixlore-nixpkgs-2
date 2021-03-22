From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Mon, 22 Mar 2021 20:57:31 +0000
Message-ID: <115857.c804389397@nixpkgs.nixlore.dev>
In-Reply-To: <115857@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#issuecomment-804389397
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That got me very confused too but I just realized that `set_of_layers` wraps results in a set, and I created duplicate layers by using a base image with the same contents. Using a different `fromImage` of also 2 layers should solve the problem.

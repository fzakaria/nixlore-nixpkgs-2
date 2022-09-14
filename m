From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Wed, 14 Sep 2022 17:16:53 +0000
Message-ID: <189977.c1247073457@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1247073457
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind if I extracted [this commit](https://github.com/NixOS/nixpkgs/pull/189977/commits/762b2647f4092ae3e42ba2c59527cf58fa90425f) and [this commit](https://github.com/NixOS/nixpkgs/pull/189977/commits/a62cba241876ab2fd30d1bd9a536c5e65b21c812) into a separate PR to merge before this is ready? On my aarch64-darwin machine, they resolve building [cargo-watch](https://github.com/NixOS/nixpkgs/issues/146349) and [xcbuild](https://github.com/NixOS/nixpkgs/pull/161561#issuecomment-1056063573).

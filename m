From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: support darwin platform
Date: Sat, 14 Nov 2020 00:35:04 +0000
Message-ID: <103748.c727100245@nixpkgs.nixlore.dev>
In-Reply-To: <103748@nixpkgs.nixlore.dev>
References: <103748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103748#issuecomment-727100245
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.ifEnable` is deprecated https://github.com/NixOS/nixpkgs/blob/888703c0264a43d2b7156b9a0e19580c9f91a7f3/lib/deprecated.nix#L47

Please use `lib.optional` and `lib.optionals`

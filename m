From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Mon, 01 Aug 2022 07:42:15 +0000
Message-ID: <184488.c1200834781@nixpkgs.nixlore.dev>
In-Reply-To: <184488@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#issuecomment-1200834781
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to elaborate on why #148646 is not sufficient:

1. here we use as much as possible from nixpkgs instead of building the vendored dependencies
2. we use the install infrastructure instead of manually overriding it completely

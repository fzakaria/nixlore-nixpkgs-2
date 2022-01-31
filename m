From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: remove gcc references
Date: Mon, 31 Jan 2022 12:50:07 +0000
Message-ID: <155235.c1025706007@nixpkgs.nixlore.dev>
In-Reply-To: <155235@nixpkgs.nixlore.dev>
References: <155235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155235#issuecomment-1025706007
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could add stdenv.cc.cc to disallowedReferences to prevent unintentional regressions. https://nixos.org/manual/nix/stable/expressions/advanced-attributes.html?highlight=disallowed#advanced-attributes

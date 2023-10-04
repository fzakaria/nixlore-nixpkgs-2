From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Wed, 04 Oct 2023 23:20:27 +0000
Message-ID: <227053.c1747778034@nixpkgs.nixlore.dev>
In-Reply-To: <227053@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#issuecomment-1747778034
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zotero 7's main dependency, Firefox ESR 102, is already deprecated before Zotero is even released, so this has become unmergeable. I am thinking of moving this to a flake, if there are users interested in support for aarch64 or building Zotero from source.

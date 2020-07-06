From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pygls: 0.8.1 -> 0.9.0
Date: Mon, 06 Jul 2020 20:07:01 +0000
Message-ID: <92495.c654439773@nixpkgs.nixlore.dev>
In-Reply-To: <92495@nixpkgs.nixlore.dev>
References: <92495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92495#issuecomment-654439773
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change will break `cmake-language-server` since it requires version 0.8.x. I can submit a patch that loosens this restriction and try pygls 0.9.0.

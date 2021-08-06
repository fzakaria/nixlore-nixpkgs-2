From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 20.0.11 -> 20.0.12, 21.0.3 -> 21.0.4, 22.0.0 -> 22.1.0
Date: Fri, 06 Aug 2021 20:58:11 +0000
Message-ID: <132920.c894514668@nixpkgs.nixlore.dev>
In-Reply-To: <132920@nixpkgs.nixlore.dev>
References: <132920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132920#issuecomment-894514668
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable. We should perhaps do an if/else to decide whether to use php 7.4 or 8 depending on the nextcloud version in the module :)

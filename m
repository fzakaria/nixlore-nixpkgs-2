From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Mon, 26 Jun 2023 18:58:15 +0000
Message-ID: <238739.c1608062256@nixpkgs.nixlore.dev>
In-Reply-To: <238739@nixpkgs.nixlore.dev>
References: <238739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739#issuecomment-1608062256
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this PR ready ?

Not yet, the current PR causes a hit on performance (maybe more pronounced on Darwin?) but @apfelkuchen6 made a good suggestion – precomputing the licenses – which gives the desired result without the evaluation hit.

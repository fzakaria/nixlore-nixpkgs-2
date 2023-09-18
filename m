From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Mon, 18 Sep 2023 17:49:08 +0000
Message-ID: <253876.c1724088855@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1724088855
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents

Regarding faketty: sudo lecture was disabled due to the pty issue, which is now solved. it could possibly be enabled in another pr.

Regarding maintaince: the difference is meant to become less over time, except for explicitly missing features in sudo-rs, which aren't many. So we shouldn't split unless it gets considerably worse, as currently it's just SETENV being missing.

---


given how large this has become and the lack of other issues with this pr I'd go for a merge, we can do the rest after merge. Is this okay with everyone?

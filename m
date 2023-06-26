From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: remove opencv to improve build time
Date: Mon, 26 Jun 2023 18:48:33 +0000
Message-ID: <235481.c1608050553@nixpkgs.nixlore.dev>
In-Reply-To: <235481@nixpkgs.nixlore.dev>
References: <235481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235481#issuecomment-1608050553
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> backport to 23.05 staging?

I don't know that this would really be eligible for backport, given it would technically be a breaking change for downstream users. Maybe if you really need it ask the 23.05 release RMs? (otherwise I guess a local override/copy would be necessary)

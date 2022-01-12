From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Wed, 12 Jan 2022 23:38:02 +0000
Message-ID: <154791.c1011550756@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1011550756
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't played around a lot with adguardhome, but if they're both so critical imo they should be their own options, and not part of a larger settings conglomerate. 

That way it's also easier to check if it's set with an assertion

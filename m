From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim2lsp: init at 0.4.4
Date: Tue, 12 Sep 2023 21:15:20 +0000
Message-ID: <254690.c1716452281@nixpkgs.nixlore.dev>
In-Reply-To: <254690@nixpkgs.nixlore.dev>
References: <254690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254690#issuecomment-1716452281
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it would be better to make nim2lsp a call to nim2Packages.callPackage nimlsp instead. I see that nitter and mosdepth uses this approach. 🤔

From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: copy channels before system eval
Date: Thu, 06 Jan 2022 07:25:21 +0000
Message-ID: <153620.c1006341117@nixpkgs.nixlore.dev>
In-Reply-To: <153620@nixpkgs.nixlore.dev>
References: <153620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153620#issuecomment-1006341117
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not entirely sure why it worked, but guessing that previously libstore wasn't involved in handling paths. prior to the doc split all nixpkgs did was `import` expressions and copy paths to the store implicitly from path literals, now that source filtering is involved there are probably more checks going on.

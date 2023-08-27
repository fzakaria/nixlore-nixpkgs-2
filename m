From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: 2.5.4 -> 3.0.0
Date: Sun, 27 Aug 2023 07:35:53 +0000
Message-ID: <251667.r1597088511@nixpkgs.nixlore.dev>
In-Reply-To: <251667@nixpkgs.nixlore.dev>
References: <251667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251667#pullrequestreview-1597088511
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why are you keeping the version at 2.5.4? 3.0.0 still supports Qt5, despite being advised against. Also QtWebKit is no longer supported and must be removed.

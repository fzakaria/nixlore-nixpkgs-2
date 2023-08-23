From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] walk: init at 1.5.2
Date: Wed, 23 Aug 2023 13:17:40 +0000
Message-ID: <250847.r1590555873@nixpkgs.nixlore.dev>
In-Reply-To: <250847@nixpkgs.nixlore.dev>
References: <250847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250847#pullrequestreview-1590555873
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend a bit of bureaucracy to keep the tree "always-buildable":

1. A commit adding `walk: init at 1.5.2`
2. The next one removing and aliasing llama

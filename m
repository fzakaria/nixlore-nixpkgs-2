From: "moonshxne" <moonshxne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-mono: 1.136 -> 1.138
Date: Sun, 17 Sep 2023 15:52:52 +0000
Message-ID: <255672.r1630096938@nixpkgs.nixlore.dev>
In-Reply-To: <255672@nixpkgs.nixlore.dev>
References: <255672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255672#pullrequestreview-1630096938
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be better to be more explicit, e.g., `install -Dm644 -t $out/share/fonts/truetype CommitMono-${version}/ttfautohint/*.ttf`?

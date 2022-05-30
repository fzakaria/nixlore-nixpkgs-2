From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Mon, 30 May 2022 21:05:29 +0000
Message-ID: <174804.c1141476287@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#issuecomment-1141476287
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back when I packaged it, I considered packaging each dependency to be too much of a pain, so I went down the poetry2nix route (which seemed like an OK choice given that it was already used in nixpkgs).

Given that the Python maintainers seem to prefer to use python packages and all dependencies are packaged now, it seems OK to me.

Also, LGTM implementation-wise.

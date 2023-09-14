From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: fix type of `settings.url_preview_url_blacklist`
Date: Thu, 14 Sep 2023 20:28:51 +0000
Message-ID: <255136.c1720102170@nixpkgs.nixlore.dev>
In-Reply-To: <255136@nixpkgs.nixlore.dev>
References: <255136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255136#issuecomment-1720102170
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A reference to me not accepting that kind of wording anymore.

Agreed!

The line I linked was something I found while investigating how synapse behaves in that regard. I'm somewhat surprised that they didn't create an alias in their configuration though (both because of the problematic naming and because of the extreme similarity). I looked at how this was implemented to understand if the `listOf str` is valid nowadays and stumbled upon blocklist vs blacklist twice at least.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: fix type of `settings.url_preview_url_blacklist`
Date: Thu, 14 Sep 2023 16:29:19 +0000
Message-ID: <255136.c1719775290@nixpkgs.nixlore.dev>
In-Reply-To: <255136@nixpkgs.nixlore.dev>
References: <255136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255136#issuecomment-1719775290
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it never worked and people expected it to work, then yes, backporting it is the correct thing to do.

If it would regress on a working configuration I'd be opposed.

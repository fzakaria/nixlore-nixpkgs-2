From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: fix type of `settings.url_preview_url_blacklist`
Date: Thu, 14 Sep 2023 17:49:44 +0000
Message-ID: <255136.c1719890298@nixpkgs.nixlore.dev>
In-Reply-To: <255136@nixpkgs.nixlore.dev>
References: <255136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255136#issuecomment-1719890298
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it would regress on a working configuration I'd be opposed.

@mweinelt The question here is how do you define "regress"?

If you mean that evaluations (i.e. the ones that declared `url_preview_url_blacklist`) that worked before will fail now then yes, it's a regression.
If you mean that the configured feature didn't work at all before (and not only that, but url previews in general) and it works as soon as you fix your config, then no, it's not a regression.

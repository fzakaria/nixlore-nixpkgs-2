From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: Remove `reloadIfChanged = true`
Date: Sat, 19 Jun 2021 03:03:35 +0000
Message-ID: <127063.r687789819@nixpkgs.nixlore.dev>
In-Reply-To: <127063@nixpkgs.nixlore.dev>
References: <127063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127063#pullrequestreview-687789819
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`reloadIfChanged` should be used sparingly. I'm not sure why it was enabled originally. There shouldn't be any problem if `fail2ban` stops running for a few moments. It reads logs and acts based on what it reads.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>

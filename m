From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/charybdis: implement reload functionality
Date: Wed, 01 Dec 2021 03:35:31 +0000
Message-ID: <148082.r819773837@nixpkgs.nixlore.dev>
In-Reply-To: <148082@nixpkgs.nixlore.dev>
References: <148082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148082#pullrequestreview-819773837
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense to me :+1:

At some point in the future, after this PR has been merged, we might want to consider updating the `description` in `reloadIfChanged` to mention security considerations. Of course end users don't even realize services they user are set to `reloadIfChanged = true;` so we could think up some sort of way to educate/notify users of the need to restart services after software updates...

Reviewed-by: aanderse <aanderse@users.noreply.github.com>

From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Mon, 28 Nov 2022 10:13:30 +0000
Message-ID: <202180.c1328831793@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1328831793
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes fair point.

> Why don't we let users use postgresqlBackup directly in their config?

Because they'd have to read and understand the mastodon module to figure this out. But maybe this is the kind of thing that better lives in the wiki than in nixpkgs?

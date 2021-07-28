From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] nixos/installer: force root fs type
Date: Wed, 28 Jul 2021 20:58:26 +0000
Message-ID: <131876.c888616687@nixpkgs.nixlore.dev>
In-Reply-To: <131876@nixpkgs.nixlore.dev>
References: <131876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131876#issuecomment-888616687
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be low risk because anyone who has used overrides on this, is highly like to use the simple solution that is `mkForce`, which still works as before.

From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.66.2 -> 2.66.3
Date: Wed, 25 Nov 2020 15:32:17 +0000
Message-ID: <104853.c733778229@nixpkgs.nixlore.dev>
In-Reply-To: <104853@nixpkgs.nixlore.dev>
References: <104853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104853#issuecomment-733778229
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Yeah, it already does that for a normal update, but not for a passthru.updateScript one. I should make it check for existing updates after the updateScript runs and I know what version it will use.

I opened https://github.com/ryantm/nixpkgs-update/issues/246 to track this.

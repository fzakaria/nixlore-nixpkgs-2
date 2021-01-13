From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update 21.03 to 21.05
Date: Wed, 13 Jan 2021 00:05:42 +0000
Message-ID: <108899.c759115186@nixpkgs.nixlore.dev>
In-Reply-To: <108899@nixpkgs.nixlore.dev>
References: <108899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108899#issuecomment-759115186
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to add 21.05 there _additionally_, considering 21.03 as a past release, but I don't much about stateVersion though.

These two are both relative comparisons rather than exact comparisons.

For the Nextcloud one: there's no nextcloud21 release yet, so nextcloud20 should be the shipped release with stateVersion==21.03 and stateVersion==21.05.
For the Hedgehog one it was a one-off rename, so 21.03+ should call it hedgehog.

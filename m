From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: add licensing information for plugins
Date: Sun, 20 Aug 2023 11:48:11 +0000
Message-ID: <238407.c1685263575@nixpkgs.nixlore.dev>
In-Reply-To: <238407@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407#issuecomment-1685263575
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius long story short, since one Nextcloud app has `agpl3Only` whereas everything else seems to have `agpl3Plus`, I decided that it doesn't make much sense to do this programmatically given the incomplete metadata from Nextcloud. Instead, the correct license must be specified manually now in a way that when omitting this, the evaluation will fail.

Further implementation notes can be found in the commit messages.

also cc @mweinelt @bachp @dasJ

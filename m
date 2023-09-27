From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.31.0 -> 0.33.0
Date: Wed, 27 Sep 2023 16:40:48 +0000
Message-ID: <250588.c1737742934@nixpkgs.nixlore.dev>
In-Reply-To: <250588@nixpkgs.nixlore.dev>
References: <250588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250588#issuecomment-1737742934
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just pushed the update to 0.33.0
upstream has removed the git dependency that was problematic, so this should be good to go.
no major changes, just the default format has been changed from toml to yaml (toml still supported though). I'm going to make a PR for the module a little later.
I'm waiting for ofborg, if anyone has time please review. (this is just a simple update).
I don't want to wait too long, since the last minor update was missed.

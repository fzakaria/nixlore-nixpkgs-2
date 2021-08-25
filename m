From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.15.1 -> 2.16
Date: Wed, 25 Aug 2021 23:17:01 +0000
Message-ID: <135710.c905938507@nixpkgs.nixlore.dev>
In-Reply-To: <135710@nixpkgs.nixlore.dev>
References: <135710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135710#issuecomment-905938507
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for following-up. I agree that it would be better to use the nixpkgs sqlite. The sqlite on nixpkgs master is at 3.35.5 and I believe that it would need to be built with -DSQLITE_ENABLE_DESERIALIZE in order to support fossil 2.16 (although I haven't tested that this works). Upgrading nixpkgs master to sqlite 3.36.0 is another option, as this feature is enabled by default with the newer version. Of course, either change to sqlite will impact many more packages than this update to fossil.

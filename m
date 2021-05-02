From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210326_dd77f71 -> pre20210429_d15a196
Date: Sun, 02 May 2021 11:02:58 +0000
Message-ID: <121263.c830790809@nixpkgs.nixlore.dev>
In-Reply-To: <121263@nixpkgs.nixlore.dev>
References: <121263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121263#issuecomment-830790809
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, seemed to be false alarm. You have to update your nix-daemon as well for getting this to work. New `nix` and 2.3 daemon appears to work, but not older(tm) unstable daemon & newer CLI. As this is still unstable software, this seems OK to me.

EDIT: the version number of the daemon protocol should be bumped retroactively to entirely get rid of this incompatibility.

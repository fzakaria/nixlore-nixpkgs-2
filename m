From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x-gtk: fix GSettings crash when opening file picker
Date: Thu, 23 Jul 2020 18:41:05 +0000
Message-ID: <92364.r454400446@nixpkgs.nixlore.dev>
In-Reply-To: <92364@nixpkgs.nixlore.dev>
References: <92364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92364#pullrequestreview-454400446
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apologies for breaking this. I must have mistakenly removed this.

I didn't have any problem on my machine while testing, even without `wrapGAppsHook`, presumably because the gsettings are included in my environment elsewhere.  I can, however, reproduce the issue using `nix-shell --pure`.

LGTM

Reviewed-by: danielfullmer <danielfullmer@users.noreply.github.com>

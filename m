From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Wed, 13 Jan 2021 13:35:38 +0000
Message-ID: <106617.c759452031@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-759452031
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has accepted a patch, changes will arrive in Firefox 86. I rebased off of current master and changed that the patch is fetched from upstream for Firefox 84/85. Nixpkgs still will have to carry a patch locally for firefox-esr.

I expect firefox to build and function as normal since these changes are not different from the ones prior, but I am still going to build firefox and test everything works against master.

Please let me know if there is anything else I need to do to have this merged.

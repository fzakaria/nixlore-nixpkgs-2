From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Wed, 16 Nov 2022 22:52:15 +0000
Message-ID: <201453.r1183438741@nixpkgs.nixlore.dev>
In-Reply-To: <201453@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#pullrequestreview-1183438741
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks :)

I wasn't keen on de-duplicating the code at first but your solution looks fine and it's probably for the best given that few changes are required for newer wlroots versions and that it's getting increasingly more difficult to get rid of older versions.

Please use a dedicated commit for merging/de-duplicating the code though (i.e. one for that and one for wlroots 0.16). I haven't done a more detailed review yet but from a quick glance the rest LGTM (apart from the temporary WIP commits).

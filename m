From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Thu, 27 Jan 2022 19:39:41 +0000
Message-ID: <147557.r865346765@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#pullrequestreview-865346765
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Ok I renamed the flag to NIXOS_OZONE_WL=1 to keep it a little shorter.

Not sure if that's a good idea but it shouldn't really matter anyway so ¯\_(ツ)_/¯

From a quick glance the diff looks ok (I haven't done any testing though).

And this is certainly much better than adding separate `-wayland` packages :)

@Enzime and thanks for testing if `--enable-features=UseOzonePlatform` is required. Seems like I was wrong and that change is still too recent.

Reviewed-by: primeos <primeos@users.noreply.github.com>

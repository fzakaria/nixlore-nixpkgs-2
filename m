From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/picom: add useLocalConfig option
Date: Sun, 12 Jun 2022 10:17:37 +0000
Message-ID: <176373.c1153121891@nixpkgs.nixlore.dev>
In-Reply-To: <176373@nixpkgs.nixlore.dev>
References: <176373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176373#issuecomment-1153121891
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and the x11 package like bspwm just rely on bspwm itself to search the config file in $HOME folder if no configFile: in there

Desktop/window managers are kind of an exception: they can't be even configured declarative (without major hacks) in most cases. Personally, I would have the service fail when `configFile` is missing/broken rather than it trying to fall back to some dot file.

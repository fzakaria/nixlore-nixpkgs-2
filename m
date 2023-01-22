From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn - anything except wireguard is broken
Date: Sun, 22 Jan 2023 00:44:52 +0000
Message-ID: <212007.c1399367775@nixpkgs.nixlore.dev>
In-Reply-To: <212007@nixpkgs.nixlore.dev>
References: <212007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212007#issuecomment-1399367775
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```pkgs.mullvad``` works as expected, but ```pkgs.mullvad-vpn``` is broken. We can wrap MULLVAD_RESOURCE_DIR for ```mullvad-daemon``` in ```mullvad-vpn``` like in ```mullvad```. I''ll make a quick fix.

Maybe I don't understand something, but why do we have two mullvad packages? cli and gui are both from the same repository, maybe we can merge this two packages and make some aliases for those, who wants to install cli and gui separately?

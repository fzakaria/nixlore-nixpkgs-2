From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch `bluez` to fix device disconnecting issues.
Date: Fri, 26 Mar 2021 10:44:04 +0000
Message-ID: <117663.c808112599@nixpkgs.nixlore.dev>
In-Reply-To: <117663@nixpkgs.nixlore.dev>
References: <117663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117663#issuecomment-808112599
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GTrunSec I wouldn't dare 🙂 I would expect that `bluez` guys will release a hotfix release ASAP if this is very critical and affects lots of people. Otherwise I don't see the reason of submitting this patch into master as it might impact other people's experience.

In my particular case the fix was:
* downgrade firmware
* install `pipewire` (`0.3.24`) and `bluez` (`5.56`) from `nixos-unstable`

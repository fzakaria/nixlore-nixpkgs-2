From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Sun, 11 Feb 2024 02:04:24 +0000
Message-ID: <229235.c1937393274@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1937393274
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate all your insight. It also seems like this has be mentioned briefly before: https://github.com/cage-kiosk/cage/issues/268 and https://github.com/cage-kiosk/cage/issues/84

Could be worth calling out `WLR_LIBINPUT_NO_DEVICES = "1"` in #281681 ?

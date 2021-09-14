From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Extension X11 Gestures hardcodes Touchegg path
Date: Tue, 14 Sep 2021 10:57:49 +0000
Message-ID: <137621.c919041842@nixpkgs.nixlore.dev>
In-Reply-To: <137621@nixpkgs.nixlore.dev>
References: <137621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137621#issuecomment-919041842
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [this](https://github.com/JoseExposito/gnome-shell-extension-x11gestures/blob/cf5376ca9489ae5ee49757d7c055e1112c56e2b1/src/touchegg/ToucheggConfig.js#L160) is where it searches for the system `touchegg` config, to determine if the package is installed

EDIT: Confirmed that editing `src/touchegg/ToucheggConfig.js` and replacing `usr` with path in `/nix/store` fixes the issue

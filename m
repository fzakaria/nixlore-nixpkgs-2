From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Fri, 17 Sep 2021 08:27:35 +0000
Message-ID: <137247.c921609216@nixpkgs.nixlore.dev>
In-Reply-To: <137247@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#issuecomment-921609216
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually made some progress.
@ju1m thanks for the tip, adding the framework in the bitmask.pro fixed the framework error. I messaged upstream.

Regarding the other error with missing debug symbols for qt.
I tried building qtbase with debug symbols and I ran into this error https://bugreports.qt.io/browse/QTBUG-76777
which is basically that this cannot be built with the version of apple sdk we are using. So until sdk is upgraded this won't build for darwin. As far as I'm concerned then we can leave it like this.

Thanks again for your help.

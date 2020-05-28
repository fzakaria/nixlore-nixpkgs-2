From: "reirob" <reirob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pokerth in gnome3 crashes, but works in plasma5
Date: Thu, 28 May 2020 15:34:18 +0000
Message-ID: <89113.c635424243@nixpkgs.nixlore.dev>
In-Reply-To: <89113@nixpkgs.nixlore.dev>
References: <89113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89113#issuecomment-635424243
X-GitHub-Login: reirob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed the unstable package and I can confirm that it works in gnome, after having logged out and restarting the display manager. However the HiDPI scaling does not work for this application under gnome (in KDE it works).

I don't know if this can be fixed too, but as a workaround I can start it from the terminal with:

`QT_SCALE_FACTOR=1.8 pokerth`

and it seems to be reasonable.

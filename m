From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 22 Sep 2024 09:47:05 +0000
Message-ID: <238386.c2366424603@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2366424603
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try:

1. Is `/etc/profile` available inside flatpak?
2. Try setting `environment.sessionVariables.FOO_BAR = "bar"`, is that also available inside flatpak?

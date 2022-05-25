From: "MaxSchlueter" <MaxSchlueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Wed, 25 May 2022 22:38:30 +0000
Message-ID: <174099.c1137916279@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1137916279
X-GitHub-Login: MaxSchlueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `dbus-update-activation-environment --systemd DISPLAY` in my login shell fixed the problem for me when I just have the `services.gnome.gnome-keyring` system service enabled.

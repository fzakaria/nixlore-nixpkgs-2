From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with gnome-keyring after fingerprint auth
Date: Tue, 21 Sep 2021 12:46:55 +0000
Message-ID: <136286.c923953179@nixpkgs.nixlore.dev>
In-Reply-To: <136286@nixpkgs.nixlore.dev>
References: <136286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136286#issuecomment-923953179
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GDM does not currently support unlocking keyring when fingerprint auth is used: https://gitlab.gnome.org/GNOME/gdm/-/issues/613
> 
> Though I would expect evolution to prompt for the keyring password when the keyring is not unlocked.

It does not, only after manually restarting gnome-keyring-daemon

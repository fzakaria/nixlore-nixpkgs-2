From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: login not saved
Date: Sun, 02 May 2021 21:10:58 +0000
Message-ID: <115383.c830872612@nixpkgs.nixlore.dev>
In-Reply-To: <115383@nixpkgs.nixlore.dev>
References: <115383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115383#issuecomment-830872612
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't seem to have fixed it for me. I'm on the latest unstable version of nixpkgs and I need to sign back in every time I start up my computer.

Sorry for the delay, did you have tried to move cache and/or the config?

Also, make sure your keyring is configured correctly, I was with this problem too, turns out I was configuring gnome-keyring wrong.

The path for cache is `~/.cache/Nextcloud/` and for config `~/.config/Nextcloud/`.

I am using `services.gnome3.gnome-keyring.enable` to enable keyring and `seahorse` to check its config.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon Desktop Environment: Gala crashes when logging in when using a device with a touchscreen
Date: Tue, 06 Oct 2020 06:07:23 +0000
Message-ID: <99674.c704050367@nixpkgs.nixlore.dev>
In-Reply-To: <99674@nixpkgs.nixlore.dev>
References: <99674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99674#issuecomment-704050367
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you found the correct error, but it's coming from gnome-settings-daemon's `gsd-wacom`.

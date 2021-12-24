From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User dbus service symlinked to nonexistent file
Date: Fri, 24 Dec 2021 20:56:15 +0000
Message-ID: <151974.c1000930149@nixpkgs.nixlore.dev>
In-Reply-To: <151974@nixpkgs.nixlore.dev>
References: <151974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151974#issuecomment-1000930149
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berbiche 

Neither `sudo nixos-rebuild switch` nor `home-manager switch --flake /home/harrison/.config/nixpkgs#harrison` replaced ~/.config/systemd/user/dbus.service

I'm gonna try restarting my system now though and see if it works after deleting it 🤔

Update: It does!

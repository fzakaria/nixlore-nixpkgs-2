From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Sat, 24 Jun 2023 13:44:52 +0000
Message-ID: <238101.c1605509258@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1605509258
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have xdg-desktop-portal-gnome and never had. It doesn't start...

update:
I'm using hyprland. I ran:
```
systemctl --user stop xdg-desktop-portal-hyprland
systemctl --user stop xdg-desktop-portal
```

and Steam started fine - with the new UI, and with the error message about dconf still there!

Then I killed Steam, restarted the portals, and it starts fine...
Even managed to start it with OBS recording it using a portal.

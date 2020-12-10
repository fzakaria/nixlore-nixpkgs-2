From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Thu, 10 Dec 2020 00:17:55 +0000
Message-ID: <106494.c742146597@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-742146597
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If xfce4-notifyd is explicitly added to dbus.packages, there's an appropriate `.service` file in the system:

```
lrwxrwxrwx 1 root root 130 Jan  1  1970 /nix/store/h7yby2r3csqhnq7napknal3yplm2hwhn-system-path/share/dbus-1/services/org.xfce.xfce4-notifyd.Notifications.service -> /nix/store/j7kzylhr7ms7ph9ihndm8bwxl5ak4i0b-xfce4-notifyd-0.6.1/share/dbus-1/services/org.xfce.xfce4-notifyd.Notifications.service
```

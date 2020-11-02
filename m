From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backintime-qt4: unbreak
Date: Mon, 02 Nov 2020 03:29:21 +0000
Message-ID: <102417.c720216787@nixpkgs.nixlore.dev>
In-Reply-To: <102417@nixpkgs.nixlore.dev>
References: <102417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102417#issuecomment-720216787
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see following in the build log:
```
#install dbus conf
install -d /nix/store/iinzv04gsbwd8kgil9d0kk0jbv4hgxs1-backintime-qt4-1.1.24/../etc/dbus-1/system.d
install --mode=644 net.launchpad.backintime.serviceHelper.conf /nix/store/iinzv04gsbwd8kgil9d0kk0jbv4hgxs1-backintime-qt4-1.1.24/../etc/dbus-1/system.d
```

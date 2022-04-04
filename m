From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glib package directory needs to have dbus uuid
Date: Mon, 04 Apr 2022 08:18:09 +0000
Message-ID: <166741.c1087255287@nixpkgs.nixlore.dev>
In-Reply-To: <166741@nixpkgs.nixlore.dev>
References: <166741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166741#issuecomment-1087255287
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add to this issue, the warning reads as follows:

```
(.io.elementary.wingpanel-wrapped_:270): wingpanel-WARNING **: 08:16:57.992: SessionManager.vala:60: Error registering client: Cannot spawn a message bus without a machine-id: Invalid machine ID in /nix/store/sxzai36pf2sk7dxwpk9hn1gqn94k4646-glib-2.70.2/var/lib/dbus/machine-id or /etc/machine-id
```

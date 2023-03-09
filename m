From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: Enabling rt-scheduler fails
Date: Thu, 09 Mar 2023 19:24:28 +0000
Message-ID: <219926.c1462646342@nixpkgs.nixlore.dev>
In-Reply-To: <219926@nixpkgs.nixlore.dev>
References: <219926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219926#issuecomment-1462646342
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you do "journalctl --boot=0 | grep scheduler" and see if you get the same message as i do on the title

yes you right, i get same error

```
Mar 10 06:19:07 osaka .gnome-shell-wr[1851]: Enabling experimental feature 'rt-scheduler'
Mar 10 06:19:07 osaka .gnome-shell-wr[1851]: Failed to set RT scheduler: Cannot invoke method; proxy is for the well-known name org.freedesktop.RealtimeKit1 without an owner, and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag
```

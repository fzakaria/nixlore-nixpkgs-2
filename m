From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: run through dbus
Date: Thu, 22 Jun 2023 19:54:55 +0000
Message-ID: <222826.c1603234414@nixpkgs.nixlore.dev>
In-Reply-To: <222826@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826#issuecomment-1603234414
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to work with `dbus.implementation = "broker"`:

```
dbus-run-session: failed to execute message bus daemon 'dbus-daemon': No such file or directory
dbus-run-session: EOF reading address from bus daemon
```

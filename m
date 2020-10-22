From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Thu, 22 Oct 2020 15:51:26 +0000
Message-ID: <97801.c714587835@nixpkgs.nixlore.dev>
In-Reply-To: <97801@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#issuecomment-714587835
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change makes it very hard to have the same configuration for unstable and stable. Could we at least make `services.dbus.socketActivated = true;` a warning instead of a hard error?

This PR used mkRemovedOptionModule, which as described in modules.nix
```
Return a module that causes a warning to be shown if the
specified option is defined
```

should **not** throw a hard error. Can you please paste a trace etc.?

From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: dynamic user and loadcredential
Date: Wed, 13 Sep 2023 19:16:32 +0000
Message-ID: <254555.c1718180704@nixpkgs.nixlore.dev>
In-Reply-To: <254555@nixpkgs.nixlore.dev>
References: <254555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254555#issuecomment-1718180704
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have systemd timers logs
```
Sep 13 19:15:01 bee systemd[1]: Started CloudFlare Dynamic DNS Client.
Sep 13 19:15:05 bee systemd[1]: cfdyndns.service: Deactivated successfully.
Sep 13 19:15:05 bee systemd[1]: cfdyndns.service: Consumed 50ms CPU time, received 24.
```
but no logs coming directly from cfdyndns.

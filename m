From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: also inherit bantime
Date: Sat, 21 Oct 2023 00:31:59 +0000
Message-ID: <244688.c1773556349@nixpkgs.nixlore.dev>
In-Reply-To: <244688@nixpkgs.nixlore.dev>
References: <244688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244688#issuecomment-1773556349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks my fail2ban config and I am not sure why yet

```
ERROR NOK: ("name 'null' is not defined",)
```

I think we now need to set `services.fail2ban.bantime` to something not being null

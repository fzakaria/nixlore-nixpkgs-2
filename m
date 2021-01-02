From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Sat, 02 Jan 2021 13:45:00 +0000
Message-ID: <107769.c753475335@nixpkgs.nixlore.dev>
In-Reply-To: <107769@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-753475335
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this broke my ACME **again** with the following error:
```
acme-<redacted>-start[1582]: 2021/01/02 11:55:15 Account <redacted> is not registered. Use 'run' to register a new account.
```
Fix was - again - to recreate `/var/lib/acme` and restart all affected services.

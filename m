From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Sat, 02 Jan 2021 18:44:54 +0000
Message-ID: <107769.c753514316@nixpkgs.nixlore.dev>
In-Reply-To: <107769@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-753514316
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can second @Ma27's result.. It just broke for me and when  switching system generations it just hangs there :/
```
A dependency job for acme-finished-<domain1>.target failed. See 'journalctl -xe' for details.
A dependency job for acme-finished-<domain2>.target failed. See 'journalctl -xe' for details.
```

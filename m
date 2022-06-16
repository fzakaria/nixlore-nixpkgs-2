From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: nut-scanner can't find dynamic libraries at runtime
Date: Thu, 16 Jun 2022 13:33:26 +0000
Message-ID: <91730.c1157667931@nixpkgs.nixlore.dev>
In-Reply-To: <91730@nixpkgs.nixlore.dev>
References: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730#issuecomment-1157667931
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming this is still an issue

```
[root@stargate:~]# nut-scanner -C
USB library not found. USB search disabled.
Neon library not found. XML search disabled.
AVAHI client library not found. AVAHI search disabled.
IPMI library not found. IPMI search disabled.
No start IP, skipping NUT bus (old connect method)

```

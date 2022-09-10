From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coyim: 0.3.11 -> 0.4
Date: Sat, 10 Sep 2022 15:27:31 +0000
Message-ID: <190665.c1242753162@nixpkgs.nixlore.dev>
In-Reply-To: <190665@nixpkgs.nixlore.dev>
References: <190665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190665#issuecomment-1242753162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a Glib fuckup:

```
INFO[0000] Welcome to CoyIM!                             version=UNKNOWN
INFO[0000] translations already exists for this version - no need to unpack again  dir=/home/emery/.local/share/coyim/translations where=i18n
INFO[0000] Using translations from                       dir=/home/emery/.local/share/coyim/translations

(CoyIM:43140): GLib-GIO-ERROR **: 10:25:55.696: No GSettings schemas are installed on the system
SIGTRAP: trace trap
PC=0x7f71df96e19f m=0 sigcode=128
signal arrived during cgo execution
```

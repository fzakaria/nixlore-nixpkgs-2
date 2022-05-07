From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phosh: add Phosh, the Phone Shell
Date: Sat, 07 May 2022 02:58:06 +0000
Message-ID: <153940.c1120119049@nixpkgs.nixlore.dev>
In-Reply-To: <153940@nixpkgs.nixlore.dev>
References: <153940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153940#issuecomment-1120119049
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other than the journalctl issues (which may be unrelated), good to go!

I built a fresh image with this module and https://github.com/NixOS/mobile-nixos/pull/468, and can see journalctl output:

```
$ sudo journalctl -u phosh
[...] : Started phosh.service
[...] : pam_unix(login:session): session opened for user [...]
```

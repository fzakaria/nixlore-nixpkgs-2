From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login and sudo failures possibly due to pam_ccreds issue
Date: Tue, 11 Aug 2020 04:08:53 +0000
Message-ID: <95017.c671712605@nixpkgs.nixlore.dev>
In-Reply-To: <95017@nixpkgs.nixlore.dev>
References: <95017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95017#issuecomment-671712605
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never used `pam_ccreds` but it wants `/var/cache/.security.db` to be created, whatever this file do:

```
Aug 09 11:17:14 austin-laptop sudo[6409]: pam_ccreds: failed to open cached credentials "/var/cache/.security.db": No such file or directory
```

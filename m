From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Tue, 23 Mar 2021 02:34:10 +0000
Message-ID: <115310.c804537141@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-804537141
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vs. master:

```
Executing 'boot' on matched hosts:

** awsserver
updating GRUB 2 menu...
1 block
installing the GRUB 2 boot loader on /dev/xvda...
Installing for i386-pc platform.
Installation finished. No error reported.

Asking host to reboot ... Remote host disconnected.
OK
Waiting for host to come online ..ssh: connect to host 54.146.222.60 port 22: Connection refused
.. OK
Running healthchecks on awsserver (54.146.222.60):
Health checks OK
Done: awsserver
```

maybe we can fix the locale issue? I'm merging, though, hopefully someone fixes the locale error up.

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] Backport AMI Boot Time and Disk Improvements
Date: Fri, 30 Oct 2020 20:41:14 +0000
Message-ID: <102182.c719787197@nixpkgs.nixlore.dev>
In-Reply-To: <102182@nixpkgs.nixlore.dev>
References: <102182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102182#issuecomment-719787197
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@ip-172-31-17-191:~]# systemd-analyze
Startup finished in 52.494s (kernel) + 11.191s (userspace) = 1min 3.686s
multi-user.target reached after 11.172s in userspace
```

`nixos-rebuild switch`'d and got:

```
[root@ip-172-31-17-191:~]# systemd-analyze
Startup finished in 9.831s (kernel) + 8.315s (userspace) = 18.146s
multi-user.target reached after 8.302s in userspace
```

I think we're good!

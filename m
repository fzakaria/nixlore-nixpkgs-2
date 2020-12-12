From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix for #89057 - systemd and bacula fight
Date: Sat, 12 Dec 2020 03:01:11 +0000
Message-ID: <106689.c743690798@nixpkgs.nixlore.dev>
In-Reply-To: <106689@nixpkgs.nixlore.dev>
References: <106689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106689#issuecomment-743690798
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@apophenia:~/projects/nixpkgs]# systemctl | grep bac
  bacula-dir.service                                                                            loaded active running   Bacula Director Daemon
  bacula-fd.service                                                                             loaded active running   Bacula File Daemon
  bacula-sd.service                                                                             loaded active running   Bacula Storage Daemon
```

Success!

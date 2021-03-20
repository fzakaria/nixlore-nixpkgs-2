From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ftputil: 5.0.0 -> 5.0.1
Date: Sat, 20 Mar 2021 12:25:32 +0000
Message-ID: <116825.r616908496@nixpkgs.nixlore.dev>
In-Reply-To: <116825@nixpkgs.nixlore.dev>
References: <116825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116825#pullrequestreview-616908496
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116825#issuecomment-803300981)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116825/results/python38Packages.ftputil/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ftputil
>>> with ftputil.FTPHost('ftp.fau.de', 'anonymous', '') as ftp_host:
...      print(ftp_host.listdir(ftp_host.curdir))
... 
['almalinux', 'aminet', 'apache', [...] 'xbmc']
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>

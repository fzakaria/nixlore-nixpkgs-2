From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Tue, 16 Aug 2022 14:52:48 +0000
Message-ID: <186536.c1216749264@nixpkgs.nixlore.dev>
In-Reply-To: <186536@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#issuecomment-1216749264
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cheers. A new problem arises:
```
$ mkdir helo
$ mount -t davfs http://127.0.0.1:9843 helo
Please enter the username to authenticate with server
http://127.0.0.1:9843 or hit enter for none.
  Username: Please enter the password to authenticate user  with server
http://127.0.0.1:9843 or hit enter for none.
  Password:  
/run/wrappers/bin/mount.davfs: Mounting failed.
XML parse error at line 2: PCDATA invalid Char value 27
```

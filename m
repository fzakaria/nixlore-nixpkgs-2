From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshfs: failed to exec fusermount3: No such file or directory
Date: Mon, 28 Sep 2020 22:34:54 +0000
Message-ID: <99044.c700319130@nixpkgs.nixlore.dev>
In-Reply-To: <99044@nixpkgs.nixlore.dev>
References: <99044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99044#issuecomment-700319130
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I already have FUSE installed:
```
> apt policy fuse             
fuse:
  Installed: 2.9.9-3
  Candidate: 2.9.9-3
  Version table:
 *** 2.9.9-3 500
        500 http://us.archive.ubuntu.com/ubuntu focal/main amd64 Packages
        100 /var/lib/dpkg/status
```
And I have `fusermount` just not `fusermount3` apparently.

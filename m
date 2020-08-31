From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Mon, 31 Aug 2020 18:29:06 +0000
Message-ID: <96432.c683951594@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-683951594
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you'll want:
```
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.enableUnstable = true;
```

to use the unstable version, and enable zfs

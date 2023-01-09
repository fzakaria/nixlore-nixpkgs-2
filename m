From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Mon, 09 Jan 2023 05:13:55 +0000
Message-ID: <207631.c1375117751@nixpkgs.nixlore.dev>
In-Reply-To: <207631@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#issuecomment-1375117751
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/borgbackup/borg/pull/7252 has the 1.2-maint commit:
```nix
  patches = [
    # Fix HashIndexSizeTestCase.test_size_on_disk_accurate problems on ZFS, borgbackup/borg#7250
    (fetchpatch {
      url = "https://github.com/borgbackup/borg/commit/537a814e53e20013a041faa7192da005f137cf5b.patch";
      hash = "sha256-dnF/FW8pS4Ub9aAL4b7zf6ZNjMZaiMqdtl5R+DlAZTM=";
    })
  ];
```

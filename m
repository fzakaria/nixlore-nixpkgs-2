From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cri-o: Update storage drivers & unit PATH
Date: Tue, 09 Feb 2021 16:12:11 +0000
Message-ID: <112443.c776055547@nixpkgs.nixlore.dev>
In-Reply-To: <112443@nixpkgs.nixlore.dev>
References: <112443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112443#issuecomment-776055547
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I may update this to follow the semantics in `kubelet` for ZFS:
```
lib.optional config.boot.zfs.enabled config.boot.zfs.package
```
For example

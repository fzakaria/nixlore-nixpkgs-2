From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.8-staging-2022-12-01_=E2=86=92?= =?utf-8?q?_2.1.8-staging-2023-01-10?=
Date: Wed, 18 Jan 2023 23:01:17 +0000
Message-ID: <207424.c1396206602@nixpkgs.nixlore.dev>
In-Reply-To: <207424@nixpkgs.nixlore.dev>
References: <207424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207424#issuecomment-1396206602
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The META commit is on tonyhutter fork. It's not a part of the openzfs's repository. `nixpkgs` though uses openzfs statically

```nix
      src = fetchFromGitHub {
        owner = "openzfs";
        repo = "zfs";
        inherit rev sha256;
      };
```

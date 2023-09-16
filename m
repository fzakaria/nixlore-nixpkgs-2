From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.13 -> 2.2.0-rc4
Date: Sat, 16 Sep 2023 13:13:21 +0000
Message-ID: <246163.c1722227814@nixpkgs.nixlore.dev>
In-Reply-To: <246163@nixpkgs.nixlore.dev>
References: <246163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246163#issuecomment-1722227814
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is still failing to build stage1 for me.

```
extra-utils> ++ /nix/store/icqhklalv093a6psh6hiv7c8dqlwa9wd-extra-utils/bin/zfs --help
extra-utils> + exitHandler
extra-utils> + exitCode=127
extra-utils> + set +e
```

```
─❯ /nix/store/icqhklalv093a6psh6hiv7c8dqlwa9wd-extra-utils/bin/zfs --help
/nix/store/icqhklalv093a6psh6hiv7c8dqlwa9wd-extra-utils/bin/zfs: symbol lookup error: /nix/store/icqhklalv093a6psh6hiv7c8dqlwa9wd-extra-utils/bin/zfs: undefined symbol: sa_protocol_names
```

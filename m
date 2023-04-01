From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Sat, 01 Apr 2023 07:27:53 +0000
Message-ID: <224042.c1492862838@nixpkgs.nixlore.dev>
In-Reply-To: <224042@nixpkgs.nixlore.dev>
References: <224042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042#issuecomment-1492862838
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rimeData` has been renamed to `rimeDataPkgs` as described in <https://github.com/NixOS/nixpkgs/pull/224042#discussion_r1155070962>.

> Thank you for your suggestion! In the NixOS CN Matrix groups, there are many rime users, we also discussed this problem, many names are suggested:
>
> - `rimeData` (causing confusion with `rime-data`)
> - `rimeDataPackages` (too long)
> - `rimeDataPkgs` (more acceptable than `rimeDataPackages`)
> - `rimeDicts` (rime data include not only dictionaries but schemas and OpenCC configs, etc)
> - `rimeSchemas` (same problem as `rimeDicts`)
> - `dataPackages`, `dataPkgs` (confusion, what data?)
>
> I think `rimeDataPkgs` should be a good choice, I have changed the name of the argument to `rimeDataPkgs`.

[Post in breaking changes announcement for unstable](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/23?u=linyinfeng) has also been updated.

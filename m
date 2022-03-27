From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Sun, 27 Mar 2022 18:09:43 +0000
Message-ID: <165978.c1079986705@nixpkgs.nixlore.dev>
In-Reply-To: <165978@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#issuecomment-1079986705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated I'm for reusing the teams structure that we have for maintainers and maybe a flag that declares whether it should be pinged for this purpose?

Also I'm reiterating that I think I'm one of the primary python package set maintainers these days, but I'm very reluctant to adding myself as a CODEOWNER for `pkgs/development/python-modules`, because I wouldn't be able to deal with the influx of notifications, when the directory sees 500-700 merges per month.

```
❯ glo --merges --before={2022-04-01} --after={2022-03-01} pkgs/development/python-modules/  | wc -l
394
❯ glo --merges --before={2022-03-01} --after={2022-02-01} pkgs/development/python-modules/  | wc -l
594
❯ glo --merges --before={2022-02-01} --after={2022-01-01} pkgs/development/python-modules/  | wc -l
740
❯ glo --merges --before={2022-01-01} --after={2021-12-01} pkgs/development/python-modules/  | wc -l
512
❯ glo --merges --before={2021-12-01} --after={2021-11-01} pkgs/development/python-modules/  | wc -l
762
❯ glo --merges --before={2021-11-01} --after={2021-10-01} pkgs/development/python-modules/  | wc -l
709

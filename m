From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 07 Aug 2022 12:55:42 +0000
Message-ID: <133537.c1207402649@nixpkgs.nixlore.dev>
In-Reply-To: <133537@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#issuecomment-1207402649
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another update of the branch.

* Rebase onto current `nixos-unstable`, i.e., 93c57a988470c1948976b1bb70abbd5855c5b810 .
* Moved the string "unstable" from the `pname` to the `version` attributes, following 01ec4349f20157dd3bbcc1f3a540eb051c47be50 .
* All new packages still refer to the current version's sources.
* All new/affected packages still build fine, up to one package: The unfree package `cups-kyocera` fails to download it's source archive; the server apparently no longer provides the file.  Notifying maintainer: @vanzef .  I'm still retaining the `cups-kyocera` related commits as they worked fine before and will likely work fine as soon as the package's source archive is available again.

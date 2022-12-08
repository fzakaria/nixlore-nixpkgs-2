From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Thu, 08 Dec 2022 00:59:31 +0000
Message-ID: <185866.c1341822010@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1341822010
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tars0x9752 @laalsaas I'm not sure why #202369 is merged earlier than this PR, but [this line](https://github.com/NixOS/nixpkgs/blob/d9eb31888b999815e35d9f9d28ef6a0fa51ba993/nixos/modules/programs/bash/blesh.nix#L12) should also be fixed within this PR or in a later one. The current configuration that the script file `ble.sh` and related files are directly put under the data directory `<prefix>/share` is wrong. They will be moved under `<prefix>/share/blesh` by this PR.

@SuperSandro2000 Can you tell what is blocking this PR?

From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 22 Dec 2021 09:51:21 +0000
Message-ID: <124378.c999438166@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-999438166
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> additional changes can be done in another PR. Waiting for ofborg to show green, then merge after building the packages.

@implr I think the only necessary change is to change the deprecation warning to an entry of `cockroachdb_20_1` to `pkgs/top-level/aliases.nix`. I'd merge after that.

@ankhers It would be great if you can add the code improvements after merging this PR :)

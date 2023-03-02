From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findex: 0.7.1 -> 0.7.2
Date: Thu, 02 Mar 2023 20:15:52 +0000
Message-ID: <219032.c1452489702@nixpkgs.nixlore.dev>
In-Reply-To: <219032@nixpkgs.nixlore.dev>
References: <219032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219032#issuecomment-1452489702
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Recreate the lockfile and use `cargoLock.lockfile = ./Cargo.lock`.
    Also in the postPatch substitute the lockfile.

2. Add `meta.badPlatforms = [ "aarch64-darwin" "x86_64-darwin" ];`

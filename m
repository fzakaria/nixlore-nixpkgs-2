From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @electron-forge/cli: init at 6.0.0-beta.54
Date: Sat, 06 Mar 2021 07:41:14 +0000
Message-ID: <115230.c791890378@nixpkgs.nixlore.dev>
In-Reply-To: <115230@nixpkgs.nixlore.dev>
References: <115230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115230#issuecomment-791890378
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other usages of `electron-forge` does work, and I'm able to build and package electron apps with it.

The above error is strange, why would electron-forge end up creating files that are read-only? Is this due to being put inside the `/nix/store`?

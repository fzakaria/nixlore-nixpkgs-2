From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flamenco, flamenco: init at 3.5
Date: Tue, 23 Apr 2024 07:41:48 +0000
Message-ID: <260812.c2071637807@nixpkgs.nixlore.dev>
In-Reply-To: <260812@nixpkgs.nixlore.dev>
References: <260812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260812#issuecomment-2071637807
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:

- updated from 3.4 to 3.5 
- removed uses [`rec {...}`](https://nix.dev/guides/best-practices#recursive-attribute-set-rec) and [`with lib;`](https://nix.dev/guides/best-practices#with-attrset-expression)
- add `fixup-yarn-lock` in nativeBuildInputs

From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3backer: init
Date: Wed, 25 Nov 2026 21:11:40 +0000
Message-ID: <169835.c7174738548@nixpkgs.nixlore.dev>
In-Reply-To: <169835@nixpkgs.nixlore.dev>
References: <169835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169835#issuecomment-7174738548
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- Use `types.nullOr types.str` for `accessFile` and `passwordFile` so they take runtime filenames; passing a Nix path literal currently copies the credential file into the store.

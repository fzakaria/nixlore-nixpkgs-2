From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira: init at 0.3.3
Date: Thu, 08 Jun 2023 13:36:32 +0000
Message-ID: <236648.r1469921756@nixpkgs.nixlore.dev>
In-Reply-To: <236648@nixpkgs.nixlore.dev>
References: <236648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236648#pullrequestreview-1469921756
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[nix-init](https://github.com/nix-community/nix-init) will be able to handle most of this if you want a quick way of doing stuff like vendoring the lock file and filling out the hashes

> the program will find the assets in current folder

looks like it also looks at the directory of executable, so putting the assets in `$out/assets` or `$out/bin/assets` might work?

https://github.com/TeamFlos/phira/blob/bfa7c3e69727f7255e81f5df366860809c233a75/prpr/src/core.rs#L44

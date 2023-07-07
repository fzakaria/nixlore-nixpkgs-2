From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Fri, 07 Jul 2023 06:10:08 +0000
Message-ID: <205407.c1624797974@nixpkgs.nixlore.dev>
In-Reply-To: <205407@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#issuecomment-1624797974
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier I tried to use multiple `outputs` but the binary is _very_ finicky about where `lib` is. It must be located absolutely from `../lib` which if `lib` is at `$lib`, then it will be at a different absolute path in the Nix store. Not even a symlink is followed.

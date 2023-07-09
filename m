From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Sun, 09 Jul 2023 09:43:55 +0000
Message-ID: <241339.c1627662463@nixpkgs.nixlore.dev>
In-Reply-To: <241339@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#issuecomment-1627662463
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NotAShelf 

> I know we've previously stated that mainProgram defaults to `pname`, but it appears that it's trying to use `@fsouza/prettierd'` after the changes.
> 
> Should we provide `prettierd` as the mainProgram so that `nix run .#prettierd` is functional again?

Good catch! TIL.
I wasn't aware that `mkYarnPackage` shadows the `pname`.

Please [undo my suggestion](https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1251291513) and set `meta.mainProgram = "prettierd"` again.
Thank you!

---

@lilyinstarlight 

That would be awesome!

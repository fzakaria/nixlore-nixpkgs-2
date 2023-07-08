From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Sat, 08 Jul 2023 17:09:51 +0000
Message-ID: <241339.c1627430114@nixpkgs.nixlore.dev>
In-Reply-To: <241339@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#issuecomment-1627430114
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NotAShelf whoops, yeah, I guess.
Keep that `wrapProgram` then :+1: 



> Additionally, I am concerned about the maintenance of the package.json - does it mean that when we would like too update it (package.json), we need to get the package.json from source manually and then copy it to the nixpkgs directory?

Yes, unfortunately.
The `package.json` needs to be updated with each version bump/release.

As far as I am aware, that's just a limitation of `mkYarnPackage` when `import-from-derivation` is disabled :(

But just to be sure:
cc @NixOS/node

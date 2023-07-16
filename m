From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ProcDaemon: init at 0.23
Date: Sun, 16 Jul 2023 15:11:06 +0000
Message-ID: <243809.r1531757925@nixpkgs.nixlore.dev>
In-Reply-To: <243809@nixpkgs.nixlore.dev>
References: <243809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243809#pullrequestreview-1531757925
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi there!

Some things:
- Please make sure the commit message follows [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md). For this addition it should be `perlPackages.ProcDaemon: init at 0.23`
- Also, src hashes in perl-packages.nix should be SRI hashes. You can convert hex hashes to SRI using `nix-hash`. I've converted the hex hash and added a code suggestion for that.

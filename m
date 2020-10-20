From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add listFilesRecursive function to filesystem
Date: Tue, 20 Oct 2020 23:39:13 +0000
Message-ID: <101096.c713200174@nixpkgs.nixlore.dev>
In-Reply-To: <101096@nixpkgs.nixlore.dev>
References: <101096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101096#issuecomment-713200174
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that sounds like what @roberth was commenting at in another PR of mine at https://github.com/NixOS/nixpkgs/pull/100660#discussion_r508095458

I had the impression that if you had the outPath interpolated then it must have built. I guess Nix is smart enough to discern between simply referencing the /nix/store entry and reading it. 

Thank you for the clarification.

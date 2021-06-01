From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds using Go from nixpkgs are not bitwise identical to builds using official Go releases
Date: Tue, 01 Jun 2021 15:08:32 +0000
Message-ID: <125198.c852203330@nixpkgs.nixlore.dev>
In-Reply-To: <125198@nixpkgs.nixlore.dev>
References: <125198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125198#issuecomment-852203330
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, this issue doesn’t break build reproducibility per se but ignores that the rest of the world uses official Go releases. So it’s almost impossible to reproduce Nixpkgs-Go-built binaries using standard toolchain and vice versa.

That said, a gentle ping to @zowoq since you are the last committer.

From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils on darwin
Date: Mon, 09 Oct 2023 06:48:11 +0000
Message-ID: <259731.c1752429691@nixpkgs.nixlore.dev>
In-Reply-To: <259731@nixpkgs.nixlore.dev>
References: <259731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259731#issuecomment-1752429691
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin @emilytrau nix-env will always try to find the newest version and evaluate it, if you could keep those minimal-bootstrap packages an older/stable version, it may solve this issue. 
I manually fake `minimal-bootstrap.coreutils-musl` to `9.2` can bypass it.

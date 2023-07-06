From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archive on Darwin embed date
Date: Thu, 06 Jul 2023 12:57:11 +0000
Message-ID: <240014.c1623635173@nixpkgs.nixlore.dev>
In-Reply-To: <240014@nixpkgs.nixlore.dev>
References: <240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240014#issuecomment-1623635173
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it's still possible to have non determinism because of the uid and gid, especially when using the nix daemon. I don't think non-determinism because of the file mode is an issue since we don't support nix store on weird filesystems that don't return sensible modes.

 I can’t speak to GNU `ar`,  but `llvm-ar` zeroes out these as well.

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildFHSEnvChroot` problem: can't create `usr/share/doc`
Date: Sun, 28 May 2023 15:19:52 +0000
Message-ID: <222754.c1566172149@nixpkgs.nixlore.dev>
In-Reply-To: <222754@nixpkgs.nixlore.dev>
References: <222754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222754#issuecomment-1566172149
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has (sort of) been fixed by making buildFHSEnv use bubblewrap rather than chroot by default. Please try again on current unstable or 23.05.

buildFHSEnvChroot still has this issue but it's deprecated, so it's unlikely to get fixed.

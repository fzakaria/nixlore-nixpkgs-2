From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "linuxPackages.nvidia_x11.persistenced: fix build"
Date: Tue, 20 Oct 2020 03:41:56 +0000
Message-ID: <101017.c712568778@nixpkgs.nixlore.dev>
In-Reply-To: <101017@nixpkgs.nixlore.dev>
References: <101017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101017#issuecomment-712568778
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc bump is the reason why, this fixes the build, but not in a good way

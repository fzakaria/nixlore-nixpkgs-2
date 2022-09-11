From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblqr: fix compilation on x86_64_darwin
Date: Sun, 11 Sep 2022 06:00:26 +0000
Message-ID: <190741.c1242893896@nixpkgs.nixlore.dev>
In-Reply-To: <190741@nixpkgs.nixlore.dev>
References: <190741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190741#issuecomment-1242893896
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blocker details: apparently after changing something in Hydra builders, the same derivation of `liblqr1` wouldn't build anymore.  So after a rebuild is needed, the failure appears.  Still, this solution on nixpkgs level seems better for similar impure issues.

@ofBorg build liblqr1

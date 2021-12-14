From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix bootstrap tools on aarch64 64k page size system
Date: Tue, 14 Dec 2021 11:08:07 +0000
Message-ID: <150659.c993430442@nixpkgs.nixlore.dev>
In-Reply-To: <150659@nixpkgs.nixlore.dev>
References: <150659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150659#issuecomment-993430442
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux bootstrap tarball appears to contain patchelf 0.9.  I suspect that the required fix was only included in 0.12.  https://github.com/NixOS/patchelf/commit/0470d6921b5a3fe8e92e356c8e11d120dbbb06c0

So... maybe it would be nicer to drop this PR and just update the tarball?  (To keep the code a little simpler.)

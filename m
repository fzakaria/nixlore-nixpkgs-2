From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: if targetPlatform.isMips: apply patchelf/pull/380
Date: Wed, 29 Jun 2022 19:19:07 +0000
Message-ID: <178207.c1170394015@nixpkgs.nixlore.dev>
In-Reply-To: <178207@nixpkgs.nixlore.dev>
References: <178207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178207#issuecomment-1170394015
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/patchelf/pull/380 has merged into patchelf.

Also, Hydra builds of the mips64el `bootstrap-files` [succeeded for the first time](https://hydra.nixos.org/build/180844367) on 2022-Jun-19.  So if we can just get that build to include this patch I think we will finally be able to post it to `tarballs.nixos.org`.

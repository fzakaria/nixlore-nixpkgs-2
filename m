From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptsetup cannot be built statically
Date: Sun, 17 Oct 2021 13:19:08 +0000
Message-ID: <134948.c945121557@nixpkgs.nixlore.dev>
In-Reply-To: <134948@nixpkgs.nixlore.dev>
References: <134948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134948#issuecomment-945121557
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this on my todo.

I got `pkgsMusl.lvm2` to build by downgrading it to the same version alpine and void are using: https://github.com/yu-re-ka/nixpkgs/commit/958a6f2a055ff03ff50f903c9744140f3ba53453
But even then, `pkgsStatic.lvm2` is still broken.

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: install with bundle binaries
Date: Mon, 07 Aug 2023 08:53:08 +0000
Message-ID: <247542.c1667462026@nixpkgs.nixlore.dev>
In-Reply-To: <247542@nixpkgs.nixlore.dev>
References: <247542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247542#issuecomment-1667462026
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the whole directory is indeed required, putting everything into `$out/opt/jextract` while leaving the wrapper binary in `$out/bin` is also fine.

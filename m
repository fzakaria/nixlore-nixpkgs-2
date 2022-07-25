From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: skip manpage/completion installs depending on host binaries
Date: Mon, 25 Jul 2022 08:13:43 +0000
Message-ID: <182788.c1193729260@nixpkgs.nixlore.dev>
In-Reply-To: <182788@nixpkgs.nixlore.dev>
References: <182788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182788#issuecomment-1193729260
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we instead use `stdenv.hostPlatform.emulator`, loosing functionalities (even just manpages) in cross compiled packages is not a nice thing to see.

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: cpu.amd.updateMicrocode has reference to bsdtar without requiring it
Date: Thu, 21 Sep 2023 06:46:26 +0000
Message-ID: <256429.c1728950456@nixpkgs.nixlore.dev>
In-Reply-To: <256429@nixpkgs.nixlore.dev>
References: <256429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256429#issuecomment-1728950456
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed by moving `libarchive` to `nativeBuildInputs` from `buildInputs`

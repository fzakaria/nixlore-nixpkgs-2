From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ukify (to cross compile)
Date: Thu, 20 Jul 2023 20:54:37 +0000
Message-ID: <244531.c1644592482@nixpkgs.nixlore.dev>
In-Reply-To: <244531@nixpkgs.nixlore.dev>
References: <244531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244531#issuecomment-1644592482
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--stub="${systemdUkify}/lib/systemd/boot/efi/linux${efiArch}.efi.stub" \` needs to be 
`--stub="${config.systemd.package}/lib/systemd/boot/efi/linux${efiArch}.efi.stub" \`

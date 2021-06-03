From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub-install: locale directory doesn't exist
Date: Thu, 03 Jun 2021 14:42:09 +0000
Message-ID: <125491.c853923555@nixpkgs.nixlore.dev>
In-Reply-To: <125491@nixpkgs.nixlore.dev>
References: <125491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125491#issuecomment-853923555
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discussed here a bit https://github.com/NixOS/nixpkgs/pull/115310
you can safely ignore it 

to hide it we could add
 `--disable-nls` to the `configureFlags`
or
`mkdir $out/share/locale` to `postInstall`

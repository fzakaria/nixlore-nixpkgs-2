From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.pl fails when / is tmpfs
Date: Fri, 23 Jun 2023 23:11:00 +0000
Message-ID: <94210.c1605102911@nixpkgs.nixlore.dev>
In-Reply-To: <94210@nixpkgs.nixlore.dev>
References: <94210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94210#issuecomment-1605102911
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone happening upon this via search engine, this error can happen when `/boot` is part of the `tmpfs` (e.g. because you used `/boot/efi` as ESP) and you go with the default config for grub2. As mentioned above, this is misconfiguration.

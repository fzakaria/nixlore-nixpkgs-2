From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No disk space in 21.05 VirtualBox OVA
Date: Fri, 23 Jul 2021 06:54:13 +0000
Message-ID: <131128.c885438649@nixpkgs.nixlore.dev>
In-Reply-To: <131128@nixpkgs.nixlore.dev>
References: <131128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131128#issuecomment-885438649
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, well we can add a new option to the `virtualbox-image.nix` for the additional disk space in the image. We then could pass the value to `additionalSpace` from `make-disk-image.nix`

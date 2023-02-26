From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image: expose memSize parameter
Date: Sun, 26 Feb 2023 17:16:26 +0000
Message-ID: <218043.c1445412780@nixpkgs.nixlore.dev>
In-Reply-To: <218043@nixpkgs.nixlore.dev>
References: <218043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218043#issuecomment-1445412780
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the change, can you update: https://github.com/NixOS/nixpkgs/blob/22adcaa4491dde18442a234252e1d7ed8c098672/doc/builders/images/makediskimage.section.md too ?

Thank you for the reminder and pointer to the docs. I've added the parameter to the non-Nix-store-only section (it is not used when `onlyNixStore = true;`).

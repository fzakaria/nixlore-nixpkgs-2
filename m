From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 26 Apr 2021 10:38:20 +0000
Message-ID: <112928.c826724803@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-826724803
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `fastStdenv` really helps.  The majority of the extra cost will be paid by hydra.nixos.org, I believe.  I'm not sure if paying 7&ndash;12% extra is worth the benefit, but I personally provide for just an insignificant bit of the build farm...

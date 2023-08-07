From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.gunicorn: replace setuptools with packaging dependency
Date: Mon, 07 Aug 2023 06:09:41 +0000
Message-ID: <247426.c1667243084@nixpkgs.nixlore.dev>
In-Reply-To: <247426@nixpkgs.nixlore.dev>
References: <247426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247426#issuecomment-1667243084
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already had a Hydra rebuild with 923a94aba48f8b0 which fixed the build.  Dropping setuptools is most likely cleaner, so I'm merging &ndash; but to `staging` to avoid rebuild for now.

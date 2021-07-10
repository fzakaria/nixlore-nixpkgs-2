From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crda: fix cross compilation
Date: Sat, 10 Jul 2021 14:26:02 +0000
Message-ID: <95363.c877646424@nixpkgs.nixlore.dev>
In-Reply-To: <95363@nixpkgs.nixlore.dev>
References: <95363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95363#issuecomment-877646424
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to fix the splicing magic.
This difference between `python3.pkgs.pycrypto` and `python3Packages.pycrypto` is very subtle and non-intuitive.
Moreover, some language frameworks (I forgot which: perl? lua?) declare one of these two forms as deprecated.

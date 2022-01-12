From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamrt copy of libcurl-gnutls.so.4 segfaults when used in steam fhs-env
Date: Wed, 12 Jan 2022 05:19:59 +0000
Message-ID: <154479.c1010646480@nixpkgs.nixlore.dev>
In-Reply-To: <154479@nixpkgs.nixlore.dev>
References: <154479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154479#issuecomment-1010646480
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anund I'm not a maintainer of the Appimage builders. @tilpner @dtzWill might help.

It's probably the naming of the Appimage-based version of the `losslesscut-bin` package that causes the confusion. (The file is named `appimage.nix`) I'll send a PR to correct it.

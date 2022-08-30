From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Batch update aws packages
Date: Tue, 30 Aug 2022 09:37:00 +0000
Message-ID: <180422.c1231419963@nixpkgs.nixlore.dev>
In-Reply-To: <180422@nixpkgs.nixlore.dev>
References: <180422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180422#issuecomment-1231419963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this PR is what broke build of `pkgsi686Linux.aws-sdk-cpp`, which blocks i686 ISO and thus also the `nixos-unstable` channel &ndash; i.e. we need to do something about it very soon.

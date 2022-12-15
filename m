From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl libhwy updates plus fixes
Date: Thu, 15 Dec 2022 09:18:46 +0000
Message-ID: <204030.c1352768690@nixpkgs.nixlore.dev>
In-Reply-To: <204030@nixpkgs.nixlore.dev>
References: <204030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204030#issuecomment-1352768690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke libjlx build (tests) on `x86_64-darwin`:
https://hydra.nixos.org/build/201744561
Other platforms build fine on Hydra.  I checked locally that reverting this merge fixes the build.

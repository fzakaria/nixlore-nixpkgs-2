From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: merge with ffmpeg-full
Date: Sun, 05 Feb 2023 10:52:52 +0000
Message-ID: <211834.c1417435991@nixpkgs.nixlore.dev>
In-Reply-To: <211834@nixpkgs.nixlore.dev>
References: <211834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211834#issuecomment-1417435991
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This apparently dropped libavresample (I checked diff of `*.pc` and other files) and some packages are now missing it, e.g. 
https://hydra.nixos.org/build/207981481 https://hydra.nixos.org/build/208009483 https://hydra.nixos.org/build/208010504

/cc https://github.com/NixOS/nixpkgs/pull/214010

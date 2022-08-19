From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation Fault in webkitgtk-2.36.5 build for 22.05
Date: Fri, 19 Aug 2022 19:43:26 +0000
Message-ID: <185695.c1221037770@nixpkgs.nixlore.dev>
In-Reply-To: <185695@nixpkgs.nixlore.dev>
References: <185695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185695#issuecomment-1221037770
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why you build your own (changed?) webkit.  It's probably bothersome, as the build is very expensive on CPU and also needs multiple GB RAM per build core.  I can't see any issues on Hydra: https://hydra.nixos.org/job/nixos/release-22.05/nixpkgs.webkitgtk.x86_64-linux

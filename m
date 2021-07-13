From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver fails to build on unstable
Date: Tue, 13 Jul 2021 21:20:54 +0000
Message-ID: <130130.c879411339@nixpkgs.nixlore.dev>
In-Reply-To: <130130@nixpkgs.nixlore.dev>
References: <130130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130130#issuecomment-879411339
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a duplicate of https://github.com/NixOS/nixpkgs/issues/129233.

In short, the NVIDIA driver currently [does not build with the 5.13 kernel](https://forums.developer.nvidia.com/t/460-67-incompatible-with-kernel-5-13-at-the-moment/177543). From what I remember back when I had a NVIDIA GPU this happens every so often when a new kernel is released. You'll have to use the 5.12 kernel for now (or try the patch posted in the forums thread if you're feeling adventurous!).

From: "fangjunzhou" <fangjunzhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnvJitLink.so.12` for `libcusparse`
Date: Wed, 21 Feb 2024 07:15:33 +0000
Message-ID: <245519.c1956027466@nixpkgs.nixlore.dev>
In-Reply-To: <245519@nixpkgs.nixlore.dev>
References: <245519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245519#issuecomment-1956027466
X-GitHub-Login: fangjunzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install pytorch with poetry2nix. And it seems that it is not using `cudaPackages.libcusparse` in nixpkg.

I saw this dependency was added to libcusparse in nixpkg explicitly by overlay:

![image](https://github.com/NixOS/nixpkgs/assets/79500078/66fb2033-863c-48b1-8a05-dd982eba5699)

Is there a particular reason `autipatchelf` cannot resolve `libnvjitlink`?

Is it possible to solve this problem for the poetr2nix version cusparse?

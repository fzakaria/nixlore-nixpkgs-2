From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Mon, 06 Jul 2020 02:43:43 +0000
Message-ID: <92219.c653985963@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-653985963
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk With ROCm 3.5 this is much more bearable since we now need 1 rather than 3 builds of LLVM+clang. Still it is currently a 6+ hour build for CI (cachix makes this only a couple minutes for most daily rebuilds). Do you think the folks tending to the main nixpkgs hydra would be okay with that?

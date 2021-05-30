From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: enable pie
Date: Sun, 30 May 2021 20:30:59 +0000
Message-ID: <124187.c851057077@nixpkgs.nixlore.dev>
In-Reply-To: <124187@nixpkgs.nixlore.dev>
References: <124187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124187#issuecomment-851057077
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your information, https://github.com/NixOS/nixpkgs/pull/104091 will enable PIE, among many other compiler security features, for very nearly everything that supports it on x86_64/i686 glibc+Linux. I changed my plans and am planning to work on Musl, Darwin, AArch64, static, etc support in a separate pull request after it is merged. The bootstraps for Musl and Darwin both need to be updated, but the x86_64/i686 glibc+Linux changes work right now. All that needs to be done is to write the documentation and disable it by default for everything but x86_64/i686 glibc+Linux which I hope to finish relatively soon.

From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sat, 17 Jun 2023 23:32:02 +0000
Message-ID: <211672.c1595887235@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1595887235
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there is updating, and then there are workarounds for the software that isn't updated. I don't think it's that hard to just download the font manually and point LaTeX to it. I myself mostly use Windows fonts, downloaded and installed into the Nix Store with `nix-add` or some such voodoo. In contrast libass takes some work to specify dependencies and build options, so its package actually is nontrivial. But I guess there could be a package for the non-variable fonts. I actually don't know if NixOS has a policy on what level of use a package needs before it is worthy of inclusion in the main repository.

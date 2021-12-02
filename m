From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Thu, 02 Dec 2021 12:43:38 +0000
Message-ID: <144779.c984594043@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-984594043
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi I just added a patch that simply removes the step that updates the ld.so cache. This should fix the problem and I don't think updating that cache has any advantage on Nix like you said. I'll try to find a moment to test it although I think all my machines have binfmt configured so it's a bit tricky.

@alyssais Thanks. Now that 20.11 has been released I think there should be some freed up time and hopefully Hydra resources for this.

FYI I found that using the Archlinux PKGBUILDs for meson related build changes was useful since Arch is already on meson 0.60.2 .

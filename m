From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kime: 2.5.6 -> 3.0.2
Date: Sun, 22 Jan 2023 18:34:26 +0000
Message-ID: <211937.c1399569349@nixpkgs.nixlore.dev>
In-Reply-To: <211937@nixpkgs.nixlore.dev>
References: <211937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211937#issuecomment-1399569349
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> had a deeper look at changes to kime, and it looks like removing the yaml format as you did was correct! many apologies. sweat
> 
> kime 3 uses custom yaml tags, which aren't supported at all by the current `pkgs.format.yaml` implementation. so your initial commit ([a1865a6](https://github.com/NixOS/nixpkgs/commit/a1865a6e6d3b7574c8eb821a187ae20c1eadc18d)) looks like the best solution after all. (rfc42 won't save us here, yaml merging tools also don't usually like the tags, so extraConfig really seems to be the only stable option)

No need to apologize! I was not aware of it too.

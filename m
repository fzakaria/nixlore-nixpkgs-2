From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Fri, 20 Jan 2023 19:28:56 +0000
Message-ID: <211672.c1398837909@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1398837909
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, glad to see someone else is interested in maintaining these fonts.

https://github.com/notofonts/notofonts.github.io still says "WORK IN PROGRESS: [...] For now, please continue to go [...] to https://github.com/googlefonts/noto-fonts to download the entire collection." Particularly since some fonts are missing, I think using https://github.com/googlefonts/noto-fonts would be better.

I already made a PR to update the fonts, https://github.com/NixOS/nixpkgs/pull/170355, but it got stalled due to koreader. I think there are also some other questions like whether switching to variable fonts is a good idea, but I think those are best answered by committing it and seeing how many people complain. Up to you if you want to reuse my Python script for processing fonts, the approach here is a bit simpler.

Also style nit, https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming says " If a package is not a release but a commit from a repository, [...] the date must be in `unstable-YYYY-MM-DD` format."

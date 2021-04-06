From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Tue, 06 Apr 2021 17:09:17 +0000
Message-ID: <118661.c814286037@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-814286037
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been still doing direct pushes to nixpkgs master occasionally, always in cases that:
- are unlikely to get any feedback (from previous experience), _and_
- don't change anything critical, _and_
- are very unlikely to break anything (or anything else, at least, e.g. trivial version+hash bumps)

I could do them through PRs, though it'd be some extra hassle that didn't seem worth it under those conditions. (They don't seem covered by the "trivial changes" bullet, as you formulate it.)  Anyway, not a big deal to me if I have to PR them.

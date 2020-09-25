From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix paths for native compilation
Date: Fri, 25 Sep 2020 04:50:16 +0000
Message-ID: <98673.c698718310@nixpkgs.nixlore.dev>
In-Reply-To: <98673@nixpkgs.nixlore.dev>
References: <98673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98673#issuecomment-698718310
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one thought I just had was that it would be *really* cool to have a test checked into nixpkgs that ensures a gccemacs can produce working .eln files. I'm not sure how that can be done since we get gccemacs from the overlay, but it would make this "will it work / won't it work on [platform]" back and forth so much easier to resolve!

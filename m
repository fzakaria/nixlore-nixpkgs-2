From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ofborg: aarch64-darwin builders are not timing out
Date: Fri, 29 Apr 2022 16:02:36 +0000
Message-ID: <170816.c1113480858@nixpkgs.nixlore.dev>
In-Reply-To: <170816@nixpkgs.nixlore.dev>
References: <170816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170816#issuecomment-1113480858
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I took a look at both machines this morning -- it appears that they got stuck in `nix-collect-garbage`. I've killed that and restarted their nix-daemon and ofborg processes and the queue appears to be shrinking. However, it might still be a while before it gets to your PRs. Thanks for filing this, and thanks for the ping, @zowoq.

I'm going to close this, because there's nothing more actionable (IMHO). Thanks again!

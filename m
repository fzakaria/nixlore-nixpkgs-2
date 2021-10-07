From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] time-ghc-modules: init at 1.0.0
Date: Thu, 07 Oct 2021 10:45:11 +0000
Message-ID: <140847.c937673582@nixpkgs.nixlore.dev>
In-Reply-To: <140847@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847#issuecomment-937673582
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> is not very informative

Yeah, that will need to be improved in a subsequent version.

> It seems to install too much stuff in bin/

Yes, unfortunately the main script has a hardcoded path to the sub-script and the HTML file. Does that add weird stuff when installed with `nix-env`?

From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.trakt: init at 1.0, coqPackages.smtcoq: init at itp22
Date: Sun, 06 Mar 2022 17:42:54 +0000
Message-ID: <162265.c1060007674@nixpkgs.nixlore.dev>
In-Reply-To: <162265@nixpkgs.nixlore.dev>
References: <162265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162265#issuecomment-1060007674
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it doesn't work now. But I know why. I shouldn't have recommend the `https://` protocol in this case because that repo is only available via `git://`. I didn't check that. Some I read that he git protocol is unsafe. Now I read up on `git://` some more and the lack of authentication means that by default anyone can write to the repo. Fortunately the owners seem to have disabled that (I can't push to it) so it shouldn't be a problem. Sorry for the mess!

From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-Run should not depend on Steam
Date: Thu, 05 Sep 2024 16:06:02 +0000
Message-ID: <232640.c2332123838@nixpkgs.nixlore.dev>
In-Reply-To: <232640@nixpkgs.nixlore.dev>
References: <232640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232640#issuecomment-2332123838
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, I had a problem where a Ruby Bundler package wouldn't work because it expected a FHS environment, breaking the build of my Jekyll site. Then I remembered the comment here. I'm happy to report `steamPackages.steam-fhsenv-without-steam.run` solved it just like the `steam-run` package would in the old times.

Therefore, this issue is solved. I still do agree that one or more separate "fhs-run" programs that would not have as many dependencies as `steam-run` would be good to have, like @Atemu suggested, but it's not what this issue is about.

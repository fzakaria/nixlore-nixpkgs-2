From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sun, 09 May 2021 02:06:47 +0000
Message-ID: <121713.c835628845@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835628845
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this up.  It of course runs significantly faster for me now.

I think this looks pretty good.  Probably ready for being merged?

This definitely isn't something that important, but if I could make one suggestion, it would be to change the package names into a link instead of (or in addition to) the build status icons:

![image](https://user-images.githubusercontent.com/64804/117558236-8497a800-b0b6-11eb-9246-ef0900817dd1.png)

It wasn't immediately obvious that I could click on the build status icons to jump to the job on Hydra.  I think if the package name was instead a link, it would be more obvious that you can click on it.

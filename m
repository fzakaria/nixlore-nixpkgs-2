From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: fix hash, unmark as broken
Date: Sun, 02 May 2021 06:51:31 +0000
Message-ID: <121462.c830761017@nixpkgs.nixlore.dev>
In-Reply-To: <121462@nixpkgs.nixlore.dev>
References: <121462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121462#issuecomment-830761017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you do any research why the hash changed? Is it intentional? Is it a reproducibility issue because the archive is generated on the fly? Until there isn't an answer for that question or a diff that there is nothing weird happening I don't feel comfortable merging this. 

----

Off topic, unrelated to that change. 

Also the maintainer did not react/notice even two months after the merge which means the person is not very active. If you want your package to continue to work as a maintainer you need to invest some time because other maintainers and commiters are not expected to fix builds failures for unrelated package and if they happen for a longer time the package might be marked as broken. A good way to notice failures is to use the unstable channel for at least the packages you maintain.

It is extra work for everyone to check failed builds every time they pop up and a while ago I marked some of those packages broken to make people less work with checking failed builds, remove insecurities that an unrelated change broke a package and because I frankly do not have the time to fix every package that does not work. The same happens when ZHF ends without any notice.

And I would appreciate it if you would stop calling out and judging people for changes they did. While technically correct it does not create a very nice atmosphere in the community and scares of especially new contributors. We also don't want to create a blame culture. New contributors are inheriently less experienced which means mistakes are more likely to happen and when they slip review it is not great but not a world breaker. Unless we have a good reason to believe otherwise we always think that people act in good faith and to the best of their knowledge.
Thank you.

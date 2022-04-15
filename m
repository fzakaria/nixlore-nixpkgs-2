From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.trakt: init at 1.0, coqPackages.smtcoq: init at itp22
Date: Fri, 15 Apr 2022 23:22:09 +0000
Message-ID: <162265.c1100467765@nixpkgs.nixlore.dev>
In-Reply-To: <162265@nixpkgs.nixlore.dev>
References: <162265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162265#issuecomment-1100467765
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of testing, it appears as if `fetchGit` is not working correctly with this site. By inspecting the `src` by running `nix build .#cln.src`, the directory structure is much more similar to the [master branch](https://www.ginac.de/CLN/cln.git/?p=cln.git;a=tree;h=refs/heads/master;hb=refs/heads/master) than it is to the [1.3.6 release](https://www.ginac.de/CLN/cln.git/?p=cln.git;a=commit;h=d4ba1cc869be2c647c4ab48ac571b1fc9c2021a9). Notice that the CMakeList.txt file is not present on 1.3.6.

I also tried supplying the commit hash, but to no avail

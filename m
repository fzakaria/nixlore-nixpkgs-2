From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 05 Dec 2020 10:20:53 +0000
Message-ID: <98234.c739173170@nixpkgs.nixlore.dev>
In-Reply-To: <98234@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#issuecomment-739173170
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@freezeboy I'm a bit reluctant into adding yet another package with complete node dependencies Nix expressions. There is a [call for node packages maintainers](https://discourse.nixos.org/t/call-for-nodepackages-maintainers/9176/16) and in general most people (I think) would like to get less of such expressions, mostly because they take a lot of disk space (even after removed of course, due to version control), see e.g: https://github.com/NixOS/nixpkgs/pull/96961#pullrequestreview-492859827 .

There was one PR in the past that aggregated a few `init` prs with node packages that people wanted to add them to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.json - https://github.com/NixOS/nixpkgs/pull/100606 . Hence, if you are motivated, it'd be much appreciated if you could do something similar. I hope I'd be able to help you with such a PR quick enough so that it won't be blocked due to merge conflicts.

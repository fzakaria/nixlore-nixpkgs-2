From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: use working patch links
Date: Tue, 27 Jul 2021 13:52:09 +0000
Message-ID: <127620.c887531514@nixpkgs.nixlore.dev>
In-Reply-To: <127620@nixpkgs.nixlore.dev>
References: <127620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127620#issuecomment-887531514
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be backported to 21.05?
I was just trying to package a nix release using:

```
nix-build release.nix -A binaryTarball.x86_64-darwin --arg nixpkgs 'fetchTarball channel:nixos-21.05'
[...]
building '/opt/facebook/nix/store/k9fb8y1xfpgbnbcms212dn9hr3hq32r7-D10638.diff.drv'...

trying https://phab.mercurial-scm.org/file/data/l7p2r4zcctcr3pzlybv2/PHID-FILE-bwjzxlz6sbegk3s4irik/D10638.diff
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download D10638.diff from any mirror

```

and ran into this issue

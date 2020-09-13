From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix build
Date: Sun, 13 Sep 2020 01:33:21 +0000
Message-ID: <97757.c691588574@nixpkgs.nixlore.dev>
In-Reply-To: <97757@nixpkgs.nixlore.dev>
References: <97757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97757#issuecomment-691588574
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails for me on macos 10.14:

```
mkdir: created directory '/nix/store/99wkygy5033ihndzmgzpdhdg3yxrwcwk-lp_solve-5.5.2.5'
mkdir: created directory '/nix/store/99wkygy5033ihndzmgzpdhdg3yxrwcwk-lp_solve-5.5.2.5/lib'
cp: -r not specified; omitting directory 'bin/ux64'
```

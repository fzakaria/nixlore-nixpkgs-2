From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrepos: update to recent version
Date: Mon, 30 Jan 2023 15:40:07 +0000
Message-ID: <211097.c1408848313@nixpkgs.nixlore.dev>
In-Reply-To: <211097@nixpkgs.nixlore.dev>
References: <211097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211097#issuecomment-1408848313
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211097` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mr

The package contains two binaries, `mr` and `webcheckout`. `mr` seems okay, at least `mr help` prints sensible help output :) But `webcheckout` fails with the following error:
```
[nix-shell:~/.cache/nixpkgs-review/pr-211097/results/mr/bin]$ ./webcheckout 
Can't locate LWP/Simple.pm in @INC (you may need to install the LWP::Simple module) (@INC contains: /nix/store/4r62651pfraj819rpyvmbq8pg2bq6k71-perl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi /nix/store/4r62651pfraj819rpyvmbq8pg2bq6k71-perl-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/4r62651pfraj819rpyvmbq8pg2bq6k71-perl-5.36.0/lib/perl5/5.36.0/x86_64-linux-thread-multi /nix/store/4r62651pfraj819rpyvmbq8pg2bq6k71-perl-5.36.0/lib/perl5/5.36.0) at ./webcheckout line 68.
BEGIN failed--compilation aborted at ./webcheckout line 68.
```

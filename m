From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add keepassxc
Date: Sun, 21 Feb 2021 02:11:22 +0000
Message-ID: <111642.r594800189@nixpkgs.nixlore.dev>
In-Reply-To: <111642@nixpkgs.nixlore.dev>
References: <111642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111642#pullrequestreview-594800189
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change LGTM

Tested successfully

```
[davidak@gaming:~/code/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 111642"
nix-build /home/davidak/.cache/nixpkgs-review/pr-111642/nixpkgs/ -A keepassxc.tests
nix-build /home/davidak/.cache/nixpkgs-review/pr-111642/nixpkgs/nixos/tests/keepassxc.nix
```

Thank you @turion!

Reviewed-by: davidak <davidak@users.noreply.github.com>

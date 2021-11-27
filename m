From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Sat, 27 Nov 2021 18:38:13 +0000
Message-ID: <146467.c980782666@nixpkgs.nixlore.dev>
In-Reply-To: <146467@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#issuecomment-980782666
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build ".#nixosTests.pam-oath-login"
error: getting status of '/nix/store/76yr5ig54sbjfp66xl0vpqhd9qldqjd4-source/nixos/tests/pam/make-test-python.nix': No such file or directory
```
i fixed it for you 

waiting for ofborg and then merging

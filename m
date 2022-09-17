From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: init at 2.16.0
Date: Sat, 17 Sep 2022 06:18:44 +0000
Message-ID: <191560.r1111406898@nixpkgs.nixlore.dev>
In-Reply-To: <191560@nixpkgs.nixlore.dev>
References: <191560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191560#pullrequestreview-1111406898
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It does not work due to the embedded Python not functioning.

```fish
[nix-shell:~/.cache/nixpkgs-review/pr-191560]$ ./results/kluctl/bin/kluctl list-images
✓ Your kluctl version is up-to-date
✗ fork/exec /run/user/1000/go-embedded-python-kluctl-369ff6acd391721f/bin/python3: no such file or directory
```

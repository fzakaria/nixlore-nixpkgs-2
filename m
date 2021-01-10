From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.48.0 -> 1.53.0
Date: Sun, 10 Jan 2021 08:19:03 +0000
Message-ID: <108915.r564838396@nixpkgs.nixlore.dev>
In-Reply-To: <108915@nixpkgs.nixlore.dev>
References: <108915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108915#pullrequestreview-564838396
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108915` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- atom
- atom-beta

`atom` runs fine, but `atom-beta` fails with:
```
nohup: failed to run command '/run/user/1000/atom-build/Atom/atom': No such file or directory
```

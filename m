From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.6.3 -> 2.6.4
Date: Tue, 02 Feb 2021 10:15:33 +0000
Message-ID: <111627.c771528379@nixpkgs.nixlore.dev>
In-Reply-To: <111627@nixpkgs.nixlore.dev>
References: <111627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111627#issuecomment-771528379
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I change the hash to one without submodules(02ajfkw818cmalvkl0kqvza85rgdgs59kw2v7b3c4v8kv00c41j3 same as the ofborg evaluation error), then I get a patch failed error when I run `nixpkgs-review wip`:
```
Applying `nixpkgs` diff...
error: patch failed: pkgs/applications/misc/keepassx/community.nix:46
error: pkgs/applications/misc/keepassx/community.nix: patch does not apply
```

From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: Fix missing getconf
Date: Wed, 07 Jun 2023 16:26:46 +0000
Message-ID: <236277.c1581162209@nixpkgs.nixlore.dev>
In-Reply-To: <236277@nixpkgs.nixlore.dev>
References: <236277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236277#issuecomment-1581162209
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small update if somebody read this.
Like @yu-re-ka mentioned, it was already fixed. I grabbed somehow a wrong commit-hash.

Now i just check the history of nixos-unstable-branch and use an commit hash from there.
The latest nixos-unstable-branch works with gitlab, with soße and scharf 😄 

For completeness:

```
builtins.fetchTarball {
  url =
    "https://github.com/NixOS/nixpkgs/archive/7409480d5c8584a1a83c422530419efe4afb0d19.tar.gz";
  sha256 = "sha256:14rv5zjrq5rpqlzc1wzh30yhn8aivwkm2zrh0bh0facbkqwrwigh";
}
```

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 17:11:47 +0000
Message-ID: <126289.c917674841@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-917674841
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, updates:

- I've rebased the changes on top of master
- completely removed the defaults (forcing module authors to think about the wrapper permissions)
- used `=` instead of `+` in chmod
- converted `nogroup` in setuid wrappers to `root`
- fixed shell quoting issues in the activation script

I've checked again that the wrappers in all modules in Nixpkgs haven't changed (besides the aformentioned changes) with the method described at the top of this thread.

From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Wed, 13 Sep 2023 14:53:11 +0000
Message-ID: <248184.c1717792712@nixpkgs.nixlore.dev>
In-Reply-To: <248184@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#issuecomment-1717792712
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, does this PR handle git (vcs ?) dependencies as specified [here](https://github.com/LycheeOrg/Lychee/blob/6285da91a1e915e4d2b1ea886935bc0ff4032e4e/composer.json#L19) ? 

If not may be it could be stated in the docs !

I'm trying to package the above software and the tooling introduced by this PR gives me this :
```
Failed to clone the git@github.com:LycheeOrg/phpstan-lychee.git repository, try running in interactive mode so that you can enter your GitHub credentials

In Filesystem.php line 255:

  /homeless-shelter/.cache/composer/vcs does not exist and could not be creat
  ed.
```

(the full nix expression is here : https://github.com/sinavir/sinavir/blob/lychee/lychee-nix/lychee.nix)

Nevertheless, this PR seems amazing ! Thanks for your work !

(PS: I'm not very familiar with composer so it may be just me not understanding how things are working)

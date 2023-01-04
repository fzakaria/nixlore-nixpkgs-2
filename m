From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allow using mkDefault/mkForce with PHP buildEnv
Date: Wed, 04 Jan 2023 16:36:35 +0000
Message-ID: <209058.c1371157440@nixpkgs.nixlore.dev>
In-Reply-To: <209058@nixpkgs.nixlore.dev>
References: <209058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209058#issuecomment-1371157440
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try this?:
```
languages.php.package = lib.mkForce (pkgs.php.buildEnv { ... });
```

Also, should this have been reported on the [devenv](https://github.com/cachix/devenv) issue tracker instead?

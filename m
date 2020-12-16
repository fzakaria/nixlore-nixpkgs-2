From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Wed, 16 Dec 2020 20:08:56 +0000
Message-ID: <92339.c746935938@nixpkgs.nixlore.dev>
In-Reply-To: <92339@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#issuecomment-746935938
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: --- Error --- nix-daemon
hash mismatch in fixed-output derivation '/nix/store/iw6fak8svqdsabkrd3dwma2x94x6mq47-source.drv':
  specified: sha256-GVXRic7cOtFiu7CXsPEykFd2JMLlrRDwJ91KwLMqBH8=
     got:    sha256-MxFV5kytpJR8irHfo+WuAw0zDesTk4FxG5XR060BGII=
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/5200wklds26rrpj0vqcgyfp1gk1ys8mk-feeds-0.16.1.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/aa0ksr66h69my33aa31681lk9acy8580-env.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/92339

1 package failed to build:
feeds

error: --- Error ------------------------------------------------------------------------------------- nix
```

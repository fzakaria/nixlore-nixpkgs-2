From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.19.6 -> 3.0.0
Date: Thu, 11 May 2023 01:21:51 +0000
Message-ID: <231083.c1543040690@nixpkgs.nixlore.dev>
In-Reply-To: <231083@nixpkgs.nixlore.dev>
References: <231083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231083#issuecomment-1543040690
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, this seems to break `dart-sass-embedded`. @kira-bruneau?

```
error: builder for '/nix/store/naphmf1vki47v42cbivmmj7lk9rh4lj4-dart-sass-embedded-1.62.1.drv' failed with exit code 69;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/1q84s8r7a16mw1l1gwimqb6vrlzicq8p-source
       > source root is source
       > patching sources
       > configuring
       > Resolving dependencies...
       > Package not available (Could not find git ref '8dddcb7b7db13984fea69fa85438acf30b56b4bb' (fatal: bad object 8dddcb7b7db13984fea69fa85438acf30b56b4bb)).
       For full logs, run 'nix log /nix/store/naphmf1vki47v42cbivmmj7lk9rh4lj4-dart-sass-embedded-1.62.1.drv'.
error: 1 dependencies of derivation '/nix/store/fakjjf4ld7mm3sk89i558w35x1j4fmpx-ruby3.2.2-sass-embedded-1.62.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v9iiqmqyw6zqmwx43hicny7mn7n5ywpp-ruby3.2.2-dartsass-ruby-3.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l63ik4agp3mvads40a3fm9x34h8nra9b-ruby3.2.2-dartsass-sprockets-3.0.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/n0lmg5hyy41ipbkp9rajrqd5i475x9xx-discourse-ruby-env-3.1.0.beta4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jj30k47l41vw5lr8aiknvn1kyf7km35w-wrapped-ruby-discourse-ruby-env-3.1.0.beta4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3ywkdq506lam0vcp9hrj3l46n7m8zkms-discourse-assets-3.1.0.beta4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mgx6brp614kpk71ihjv07df8lgxzbsww-discourse-assets-3.1.0.beta4.drv' failed to build
error: 3 dependencies of derivation '/nix/store/hk6nfsnqdfazq36fp3nvxa30nv9w0qgd-discourse-3.1.0.beta4.drv' failed to build
error: 3 dependencies of derivation '/nix/store/lxdpb32wfn6r41r3ic2rary0m4qwm76s-discourse-3.1.0.beta4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m8d3k2a32rwb91azlib1583y4856pl76-shopware-cli-0.1.62.drv' failed to build
error: 4 dependencies of derivation '/nix/store/abhqdp78dgspjafjvzs9zwiccbsaalhr-review-shell.drv' failed to build
4 packages failed to build:
dart-sass-embedded discourse discourseAllPlugins shopware-cli
```

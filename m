From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubespy: init at 0.5.1
Date: Sun, 05 Jul 2020 21:37:42 +0000
Message-ID: <92197.c653942261@nixpkgs.nixlore.dev>
In-Reply-To: <92197@nixpkgs.nixlore.dev>
References: <92197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92197#issuecomment-653942261
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on Darwin
- [x] executables tested on Darwin
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected
- [x] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

##### Comments

Tested only execution of kubespy with no arguments, it prints help for the command.

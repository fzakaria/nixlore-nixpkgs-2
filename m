From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Is_there_the_yarn2+_that_yarnpkg_/_berry_=EF=BC=9F?=
Date: Tue, 25 Aug 2020 14:52:08 +0000
Message-ID: <96283.c680073884@nixpkgs.nixlore.dev>
In-Reply-To: <96283@nixpkgs.nixlore.dev>
References: <96283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96283#issuecomment-680073884
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if I'm using it in the optimal way but you can use yarn 2 with yarn 1. I use it on NixOS.
> 
> > Yarn 2 and later are meant to be managed on a by-project basis
> 
> ```shell
> # Move into your project folder:
> 
> cd ~/path/to/project
> 
> # Run the following command:
> 
> yarn policies set-version berry # below v1.22
> yarn set version berry          # on v1.22+
> ```
> 
> https://yarnpkg.com/getting-started/install/

Yarn2 strictly uses ..yarnrc.yml  as a config file in your NIXOS？

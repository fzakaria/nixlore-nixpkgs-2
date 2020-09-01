From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: use poetry2nix for python build dependencies
Date: Tue, 01 Sep 2020 13:19:12 +0000
Message-ID: <96706.c684847131@nixpkgs.nixlore.dev>
In-Reply-To: <96706@nixpkgs.nixlore.dev>
References: <96706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96706#issuecomment-684847131
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where does this dependency specification come from? Not from https://github.com/googlefonts/noto-fonts.

It is just the requirements.txt converted to a trivial poetry package toml file. (I used `cat requirements.txt | poetry add` which worked just as expected.)



> I find it absurd to use `poetry2nix` for such a trivial package in Nixpkgs.

I find it absurd that @sternenseemann had to spend hours bumping python dependencies for https://github.com/NixOS/nixpkgs/pull/96315#pullrequestreview-478220112

This PR took me literally 10 minutes to write, everything is automated by poetry2nix.

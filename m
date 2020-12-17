From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.janeStreet:_0.13_=E2=86=92_0.14?=
Date: Thu, 17 Dec 2020 00:59:57 +0000
Message-ID: <106386.c747135724@nixpkgs.nixlore.dev>
In-Reply-To: <106386@nixpkgs.nixlore.dev>
References: <106386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106386#issuecomment-747135724
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dabbled around a bit and went through the opam files of the packages. I've noticed the following things

* We could enable tests
* Some `minimumOCamlVersion`s differ from 4.08

I've implemented changes based on that, you can see the changes comparing to your branch [here](https://github.com/vbgl/nixpkgs/compare/ocaml-janestreet-0.14...sternenseemann:ocaml-janestreet-0.14).

I've also changed some dependencies around based on my testing and the opam files, I'm not 100% sure about those, maybe I missed a propagation here or there, I guess a second pair of eyes would help there :)

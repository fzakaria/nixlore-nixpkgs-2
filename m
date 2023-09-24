From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Having Blender stable and LTS versions
Date: Sun, 24 Sep 2023 06:39:49 +0000
Message-ID: <256845.c1732501938@nixpkgs.nixlore.dev>
In-Reply-To: <256845@nixpkgs.nixlore.dev>
References: <256845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256845#issuecomment-1732501938
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to do it but I have no experience with making packages whatsoever :c

while it's not same as maintaining multiple versions of blender in `nixpkgs`

there is a `blender-bin` flake that packages officially published binaries from blender

```
nix search blender-bin
* packages.x86_64-linux.blender_2_79 (2.79-20190523-054dbb833e15)

* packages.x86_64-linux.blender_2_81 (2.81a)

* packages.x86_64-linux.blender_2_82 (2.82a)

* packages.x86_64-linux.blender_2_83 (2.83.9)

* packages.x86_64-linux.blender_2_90 (2.90.1)

* packages.x86_64-linux.blender_2_91 (2.91.2)

* packages.x86_64-linux.blender_2_92 (2.92.0)

* packages.x86_64-linux.blender_2_93 (2.93.7)

* packages.x86_64-linux.blender_3_0 (3.0.1)

* packages.x86_64-linux.blender_3_1 (3.1.2)

* packages.x86_64-linux.blender_3_2 (3.2.2)

* packages.x86_64-linux.blender_3_3 (3.3.1)

* packages.x86_64-linux.blender_3_4 (3.4.1)

* packages.x86_64-linux.blender_3_5 (3.5.1)

* packages.x86_64-linux.blender_3_6 (3.6.3)

* packages.x86_64-linux.default (3.6.3)

```

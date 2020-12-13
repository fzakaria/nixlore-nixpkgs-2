From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Align JDK packages
Date: Sun, 13 Dec 2020 07:48:43 +0000
Message-ID: <106716.c743969463@nixpkgs.nixlore.dev>
In-Reply-To: <106716@nixpkgs.nixlore.dev>
References: <106716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106716#issuecomment-743969463
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found that `pkgs/development/compilers/openjdk/darwin` is actually Zulu binary distribution. We should unify them.

Note: we don't need `ZuluJCEPolicies.zip` anymore.
https://docs.azul.com/zulu/zulurelnotes-archive/ZuluReleaseNotes/RunningZulu.htm

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Mon, 22 Nov 2021 18:57:32 +0000
Message-ID: <146765.c975825186@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-975825186
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW it was failing for me on macos 10.15, and hydra (our CI system https://hydra.nixos.org/eval/1724521?filter=frozendict&compare=1724426&full=) is running a mix of 10.15 and 10.14 (correct me?)

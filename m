From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow_2: 2.3.0 -> 2.3.1
Date: Fri, 20 Nov 2020 18:21:03 +0000
Message-ID: <104400.c731334031@nixpkgs.nixlore.dev>
In-Reply-To: <104400@nixpkgs.nixlore.dev>
References: <104400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104400#issuecomment-731334031
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because ML software in nix is currently in an awful state, I fully expect everything to break on this point release update, because of course it will.

I have tested only that it builds with CUDA 11, and that the derivation has the correct sha for the non CUDA build.

The removed patch was removed because it is merged in this version.

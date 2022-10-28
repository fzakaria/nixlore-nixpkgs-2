From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-bin: relax protobuf, tensorboard version constraints to fix build
Date: Fri, 28 Oct 2022 20:50:46 +0000
Message-ID: <198321.c1295452501@nixpkgs.nixlore.dev>
In-Reply-To: <198321@nixpkgs.nixlore.dev>
References: <198321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198321#issuecomment-1295452501
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conclusion from https://github.com/NixOS/nixpkgs/issues/198342 is that it's not possible to work around, but that a fix on the `pythonRelaxDepsHook` side of things should be straightforward.

That change will cause a massive set of rebuilds, so I'd like to keep it separate from this PR.

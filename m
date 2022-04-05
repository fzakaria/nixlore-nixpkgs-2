From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-cli: support cross compile
Date: Tue, 05 Apr 2022 13:17:50 +0000
Message-ID: <167267.c1088693323@nixpkgs.nixlore.dev>
In-Reply-To: <167267@nixpkgs.nixlore.dev>
References: <167267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167267#issuecomment-1088693323
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how could I test this on my x86 machine if possible ?

`nix-build -A pkgsCross.aarch64-multiplatform.wireshark-cli` should do it.

UPDATE: Yes, that worked.

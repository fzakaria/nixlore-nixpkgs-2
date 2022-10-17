From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Mon, 17 Oct 2022 18:46:05 +0000
Message-ID: <196123.c1281320942@nixpkgs.nixlore.dev>
In-Reply-To: <196123@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#issuecomment-1281320942
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg frequently fails to build on the staging branch because it can't use binaries from hydra and so has often has to build a huge number of dependencies  for simple packages, which frequently timeout. It's not related to this PR specifically.

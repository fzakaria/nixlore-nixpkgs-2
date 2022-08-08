From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid hardcoding toolchains in build tools / compilers
Date: Mon, 08 Aug 2022 23:57:04 +0000
Message-ID: <185742.c1208739174@nixpkgs.nixlore.dev>
In-Reply-To: <185742@nixpkgs.nixlore.dev>
References: <185742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185742#issuecomment-1208739174
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/bazel I plan on making changes to bazel based on this, to reduce the amount of hardcoded inputs that get passed into toolchains. In particular for bazel, hardcoding inputs makes it really really hard to ensure all the toolchains are configured in a way that bazel is fully aware of the inputs, which leads to a lot of pain when trying to set up remote execution.

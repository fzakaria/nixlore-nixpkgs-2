From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Fri, 12 Nov 2021 06:36:48 +0000
Message-ID: <134758.c966861479@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-966861479
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra doesn't run Monterey yet (it doesn't even run Big Sur), so let's disable `doInstallCheck` on `aarch64-darwin`, and people running Monterey will be able to download `bazel_4` from the nix binary cache.
I've noticed this issue with some other packages as well: they cannot be built on newer versions of macOS, but downloading them from hydra and running them is all good, I think a lot of those issues are the same @toonn is hitting in the SDK update.

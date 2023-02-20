From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runCommand fails when using __structuredAttrs
Date: Mon, 20 Feb 2023 15:46:20 +0000
Message-ID: <213641.c1437222235@nixpkgs.nixlore.dev>
In-Reply-To: <213641@nixpkgs.nixlore.dev>
References: <213641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213641#issuecomment-1437222235
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idk why it would be the case, but the error itself sounds like the $stdenv var is empty when trying to run default-builder.sh:

https://github.com/NixOS/nixpkgs/blob/92247c104e4363e6dbb2ebb794cbfd7165b3031d/pkgs/stdenv/generic/default-builder.sh#L1-L6

Not sure if this might be related to https://github.com/NixOS/nixpkgs/commit/238a6053c43f7ac2e3dcc3d3c7f29f1e0c0be589 or if that's a red herring.

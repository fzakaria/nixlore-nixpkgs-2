From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: 4.1.2 -> 4.1.3, fix maintainer
Date: Wed, 09 Aug 2023 19:22:26 +0000
Message-ID: <247732.c1672015011@nixpkgs.nixlore.dev>
In-Reply-To: <247732@nixpkgs.nixlore.dev>
References: <247732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247732#issuecomment-1672015011
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some testing. pytestCheckHook tries to test the wrong files, and when directed at `test/` it fails to run the tests. The current check on the other hand does the same as the [upstream ci](https://github.com/silx-kit/hdf5plugin/blob/main/.github/workflows/ci.yml#L109).

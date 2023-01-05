From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ioquake3: fix binaries installation location; bump version
Date: Thu, 05 Jan 2023 00:02:03 +0000
Message-ID: <209008.c1371561074@nixpkgs.nixlore.dev>
In-Reply-To: <209008@nixpkgs.nixlore.dev>
References: <209008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209008#issuecomment-1371561074
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `FULLBINEXT=` to `installFlags` removes the annoying architecture extensions on the executable file names (e.g. `ioquake3` instead of `ioquake3.x86_64`).

However the package's documentation consistently references the packaged executables with architecture suffix (e.g. `ioquake3.x86_64.exe`) so we should follow their convention unless someone has a strong opinion to the contrary.

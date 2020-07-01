From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.2 -> 3.3.1
Date: Wed, 01 Jul 2020 13:43:50 +0000
Message-ID: <91926.r440878199@nixpkgs.nixlore.dev>
In-Reply-To: <91926@nixpkgs.nixlore.dev>
References: <91926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91926#pullrequestreview-440878199
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff needs improvement. See comments on enabling for python3.5->3.6
* [x] No built-in tests run. Try using ``doCheck = true; checkPhase = "pushd tests && ./run.sh && popd";``
* [ ] I haven't tried building/testing this yet.

From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Mon, 06 Mar 2023 13:26:24 +0000
Message-ID: <218265.c1456134843@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1456134843
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another note for later (but not to delay the merge):
- [ ] Apparently one can also encounter the ```libstdc++.so.6: version `GLIBCXX_3.4.30' not found``` issue when cuda-enabled packages use scipy: https://gist.github.com/SomeoneSerge/7883b70e11ba4d874f65dbe39de99cf1#file-gistfile0-txt-L816 (built from https://github.com/SomeoneSerge/pkgs/blob/master/pkgs/gpflow.nix)

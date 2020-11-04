From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.qiskit-{aer,aqua} tests take way too long
Date: Wed, 04 Nov 2020 16:49:04 +0000
Message-ID: <102724.c721846908@nixpkgs.nixlore.dev>
In-Reply-To: <102724@nixpkgs.nixlore.dev>
References: <102724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102724#issuecomment-721846908
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, because I'm giving them 32 cores. However, I was maxing out the server reviewing other PRs. maybe a situation where the tests think they have more cores available than they really do?

Even in the previous issue https://github.com/Qiskit/qiskit-aer/issues/892#issuecomment-695847299 , it took me 20 minutes with 32 cores (I guess NIX_BUILD_CORES isn't respected by nix-build, but --cores is).

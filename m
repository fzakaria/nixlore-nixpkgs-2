From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam version 1.0.0.68 not available from steam servers (package broken)
Date: Tue, 23 Mar 2021 13:32:32 +0000
Message-ID: <117347.c804905762@nixpkgs.nixlore.dev>
In-Reply-To: <117347@nixpkgs.nixlore.dev>
References: <117347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117347#issuecomment-804905762
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem! I hit the same problem last night while trying to get Proton's runtime working. The unstable channel will advance on its own eventually, until then you can build off of the git master branch or carry [the bump commit](https://github.com/NixOS/nixpkgs/commit/826c65988b0602885312d62b74b297019e27e352) as an overlay.

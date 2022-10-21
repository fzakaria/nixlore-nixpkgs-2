From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.deldir fails to build on Darwin
Date: Fri, 21 Oct 2022 00:53:31 +0000
Message-ID: <196940.c1286322084@nixpkgs.nixlore.dev>
In-Reply-To: <196940@nixpkgs.nixlore.dev>
References: <196940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196940#issuecomment-1286322084
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure it is useful data, but I've attached the output of the suggested command (with `--arg supportedSystems '["x86_64-darwin"]'`) ran on a `x86_64-linux` machine. Obviously this won't give you the derivations, but maybe the package names are enough?
[packages.json.txt](https://github.com/NixOS/nixpkgs/files/9834831/packages.json.txt)
[stderr.log](https://github.com/NixOS/nixpkgs/files/9834828/stderr.log)

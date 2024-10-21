From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Daggerfall Unity
Date: Mon, 21 Oct 2024 06:47:48 +0000
Message-ID: <109385.c2425736359@nixpkgs.nixlore.dev>
In-Reply-To: <109385@nixpkgs.nixlore.dev>
References: <109385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109385#issuecomment-2425736359
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working to see if I can do this. Some findings:

- [Discussion which petered out](https://discourse.nixos.org/t/packaging-unity-games/23957/6)
- [Upstream build instructions](https://github.com/Interkarma/daggerfall-unity/wiki/Building-DFU-for-distribution) (GUI only)
- There is no `.csproj` or `.sln` file in the project, so I don't know whether it's buildable using their sources.

Update: I was able to package the released software. If someone is able to improve that to build from source that would be fantastic.

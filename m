From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.*_5*: 5.0.0 -> 5.0.6
Date: Fri, 04 Jun 2021 21:43:25 +0000
Message-ID: <125736.c855015860@nixpkgs.nixlore.dev>
In-Reply-To: <125736@nixpkgs.nixlore.dev>
References: <125736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125736#issuecomment-855015860
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125736` at 30a5a5af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- dotnetCorePackages.net_5_0 <https://gist.github.com/c7a34ce5c89f1bc7f38e32cdc1619579>
- fsharp41 <https://gist.github.com/0c8406f1e8eadca92fb5339688ddb0a6>
- msbuild <https://gist.github.com/f4af96a9ceba05c536d33ca6fb6f0783>
- omnisharp-roslyn <https://gist.github.com/ad5eedf49eca4ca423f9e28b19c4c4d2>
- opentabletdriver <https://gist.github.com/3456b652f85c5ec38feaeae23d3c0365>
- osu-lazer <https://gist.github.com/14cc3e4d818a2e86cab3d53c92e29c30>
- roslyn <https://gist.github.com/41ff52c67ccf29c942ca037898fbe88b>
- ryujinx <https://gist.github.com/934a45d0b17327e12d22c628acc58781>

  4 packages built successfully:

- dotnet-sdk_5 (dotnetCorePackages.sdk_5_0)
- dotnetCorePackages.aspnetcore_5_0
- jellyfin
- jetbrains.rider

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125736` at 804bde8e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- fsharp41 <https://gist.github.com/6e306a27d30d26b2a4663ab7433c2216>
- jetbrains.rider <https://gist.github.com/e6bc8cfc39dbd5c59de78a562fa61786>
- msbuild <https://gist.github.com/a6a1e6041b3bd22c07bdabf69b66d2ad>
- omnisharp-roslyn <https://gist.github.com/67c509b3908b91a183daf901215aec3b>
- roslyn <https://gist.github.com/7eafa613ef352b35fd3c5106edba6b4d>

  4 packages built successfully:

- dotnet-sdk_5 (dotnetCorePackages.sdk_5_0)
- dotnetCorePackages.aspnetcore_5_0
- dotnetCorePackages.net_5_0
- opentabletdriver

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.6 -> 1.9.6p1
Date: Tue, 16 Mar 2021 14:38:10 +0000
Message-ID: <116524.c800315295@nixpkgs.nixlore.dev>
In-Reply-To: <116524@nixpkgs.nixlore.dev>
References: <116524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116524#issuecomment-800315295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116524` at 2457d64a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mysql-workbench

  7 packages built successfully:

- charliecloud <https://gist.github.com/8575ff46296d49939d378ccdc8699694>
- interlock <https://gist.github.com/70d314c479d332650e33e4baf4932557>
- lxqt.lxqt-sudo <https://gist.github.com/cc58a6e6dde45aa8bdb52abff33ca504>
- passExtensions.pass-tomb <https://gist.github.com/f334ea6ee9cef9a91124abd0afd87786>
- qsudo <https://gist.github.com/48b39809999e74808205c4a182d88537>
- sudo <https://gist.github.com/67cc3724b42888ad5965c67c65d35db2>
- tomb <https://gist.github.com/34978f5cc75c09cab3fc242f5e07af7f>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`configureFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/sudo/default.nix:45:3:
```
   |
45 |   configureFlagsArray = [
   |   ^
```
--------

Result of `nixpkgs-review pr 116524` at 2457d64a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mysql-workbench

  7 packages built successfully:

- charliecloud <https://gist.github.com/84dc9e93de5df9060bd9ab74a954351d>
- interlock <https://gist.github.com/facb24b1aafeac17d73ae4602373fb3c>
- lxqt.lxqt-sudo <https://gist.github.com/2b9b64a2232e65132eb878b3fbd959a9>
- passExtensions.pass-tomb <https://gist.github.com/3739a9677cbfb21fdd153f5066c94447>
- qsudo <https://gist.github.com/3f61e6b3ecd6731094028e11919cf46f>
- sudo <https://gist.github.com/519408fd04a3847a7363a4dacc8c2eec>
- tomb <https://gist.github.com/55b38af454d16a59f4f296667f03aaea>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`configureFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/sudo/default.nix:45:3:
```
   |
45 |   configureFlagsArray = [
   |   ^
```

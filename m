From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.1.4 -> 3.1.5
Date: Thu, 18 Jun 2020 07:35:56 +0000
Message-ID: <90647.c645838312@nixpkgs.nixlore.dev>
In-Reply-To: <90647@nixpkgs.nixlore.dev>
References: <90647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90647#issuecomment-645838312
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages failing to build are not regressions, according to hydra-check:

```
Build Status for nixpkgs.pantalaimon.x86_64-linux on unstable
✖ (Dependency failed) pantalaimon-0.6.1 from 2020-06-17 - https://hydra.nixos.org/build/122412621

Last Builds:
✖ (Dependency failed) pantalaimon-0.6.1 from 2020-06-15 - https://hydra.nixos.org/build/122265451
✖ (Failed) pantalaimon-0.6.1 from 2020-06-11 - https://hydra.nixos.org/build/122070144
✖ (Failed) pantalaimon-0.6.1 from 2020-06-03 - https://hydra.nixos.org/build/120807952
✔ pantalaimon-0.6.1 from 2020-05-28 - https://hydra.nixos.org/build/120783146
✔ pantalaimon-0.5.1 from 2020-05-13 - https://hydra.nixos.org/build/119124797
✔ pantalaimon-0.5.1 from 2020-05-12 - https://hydra.nixos.org/build/119087322
✔ pantalaimon-0.5.1 from 2020-05-08 - https://hydra.nixos.org/build/118569280
✔ pantalaimon-0.5.1 from 2020-05-06 - https://hydra.nixos.org/build/118329061
✔ pantalaimon-0.5.1 from 2020-04-28 - https://hydra.nixos.org/build/117852228
Build Status for nixpkgs.python38Packages.matrix-nio.x86_64-linux on unstable
✖ (Dependency failed) python3.8-matrix-nio-0.12.0 from 2020-06-17 - https://hydra.nixos.org/build/122412307

Last Builds:
✖ (Dependency failed) python3.8-nio-0.10.0 from 2020-06-15 - https://hydra.nixos.org/build/122261238
✖ (Dependency failed) python3.8-nio-0.6 from 2020-01-22 - https://hydra.nixos.org/build/110755720
✖ (Dependency failed) python3.8-nio-0.6 from 2020-01-21 - https://hydra.nixos.org/build/110566190
✖ (Dependency failed) python3.8-nio-0.6 from 2020-01-14 - https://hydra.nixos.org/build/110358554
✖ (Dependency failed) python3.8-nio-0.6 from 2020-01-13 - https://hydra.nixos.org/build/109773697
✖ (Dependency failed) python3.8-nio-0.6 from 2020-01-03 - https://hydra.nixos.org/build/109312141
✖ (Dependency failed) python3.8-nio-0.6 from 2019-12-31 - https://hydra.nixos.org/build/109245449
✖ (Dependency failed) python3.8-nio-0.6 from 2019-12-20 - https://hydra.nixos.org/build/108653843
✔ python3.8-nio-0.6 from 2019-12-19 - https://hydra.nixos.org/build/108477223
Build Status for nixpkgs.weechatScripts.weechat-matrix.x86_64-linux on unstable
✖ (Dependency failed) python3.8-weechat-matrix-0.1.0 from 2020-06-17 - https://hydra.nixos.org/build/122412398

Last Builds:
✖ (Dependency failed) python3.8-weechat-matrix-0.1.0 from 2020-06-15 - https://hydra.nixos.org/build/122268853
✔ python3.7-weechat-matrix-0.1.0 from 2020-06-11 - https://hydra.nixos.org/build/122081251
✔ python3.7-weechat-matrix-0.1.0 from 2020-05-29 - https://hydra.nixos.org/build/120829531
✔ python3.7-weechat-matrix-0.1.0 from 2020-05-13 - https://hydra.nixos.org/build/119124484
✔ python3.7-weechat-matrix-0.1.0 from 2020-05-12 - https://hydra.nixos.org/build/119100657
✔ python3.7-weechat-matrix-0.1.0 from 2020-05-10 - https://hydra.nixos.org/build/118765670
```

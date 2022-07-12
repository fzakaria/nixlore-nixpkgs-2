From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libressl fails to build on aarch64-darwin
Date: Tue, 12 Jul 2022 13:45:18 +0000
Message-ID: <181187.c1181780275@nixpkgs.nixlore.dev>
In-Reply-To: <181187@nixpkgs.nixlore.dev>
References: <181187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181187#issuecomment-1181780275
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build status reveals that it is broken for 3.5.x:

```
Build Status for libressl.aarch64-darwin on nixpkgs/nixpkgs-unstable-aarch64-darwin
✖ (Failed) libressl-3.5.3 from 2022-07-10 - https://hydra.nixos.org/build/183488247

Last Builds:
✔ libressl-3.4.3 from 2022-07-08 - https://hydra.nixos.org/build/183139218
✔ libressl-3.4.3 from 2022-06-29 - https://hydra.nixos.org/build/182097985
✔ libressl-3.4.3 from 2022-06-19 - https://hydra.nixos.org/build/180842136
✔ libressl-3.4.3 from 2022-06-03 - https://hydra.nixos.org/build/179165929
✔ libressl-3.4.3 from 2022-05-24 - https://hydra.nixos.org/build/178149238
✔ libressl-3.4.3 from 2022-05-18 - https://hydra.nixos.org/build/177217643
✔ libressl-3.4.3 from 2022-05-09 - https://hydra.nixos.org/build/176215389
✔ libressl-3.4.3 from 2022-05-09 - https://hydra.nixos.org/build/176154914
✔ libressl-3.4.3 from 2022-05-02 - https://hydra.nixos.org/build/175390157

Build Status for libressl_3_5.aarch64-darwin on nixpkgs/nixpkgs-unstable-aarch64-darwin
✖ (Failed) libressl-3.5.3 from 2022-07-10 - https://hydra.nixos.org/build/183488105

Last Builds:
✖ (Failed) libressl-3.5.2 from 2022-07-08 - https://hydra.nixos.org/build/183124019
✖ (Failed) libressl-3.5.2 from 2022-06-29 - https://hydra.nixos.org/build/182105534
✖ (Failed) libressl-3.5.2 from 2022-06-28 - https://hydra.nixos.org/build/180840778
✖ (Failed) libressl-3.5.2 from 2022-06-03 - https://hydra.nixos.org/build/179162785
✖ (Failed) libressl-3.5.2 from 2022-05-28 - https://hydra.nixos.org/build/178141752
✖ (Failed) libressl-3.5.2 from 2022-05-17 - https://hydra.nixos.org/build/177199137
✖ (Failed) libressl-3.5.2 from 2022-05-09 - https://hydra.nixos.org/build/176215593
✖ (Failed) libressl-3.5.2 from 2022-05-09 - https://hydra.nixos.org/build/176146054

```

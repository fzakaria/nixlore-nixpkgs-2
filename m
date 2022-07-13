From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Wed, 13 Jul 2022 08:28:06 +0000
Message-ID: <138783.c1182925550@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-1182925550
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is broken on hydra again:

```
Build Status for racket.x86_64-darwin on nixpkgs/trunk
✖ (Failed) racket-8.5 from 2022-05-28 - https://hydra.nixos.org/build/178211432

Last Builds:
✖ (Failed) racket-8.5 from 2022-05-17 - https://hydra.nixos.org/build/177097751
✖ (Failed) racket-8.5 from 2022-05-11 - https://hydra.nixos.org/build/176023737
✖ (Cancelled) racket-8.5 from 2022-05-06 - https://hydra.nixos.org/build/175765106
✔ racket-8.5 from 2022-05-02 - https://hydra.nixos.org/build/175301717
✖ (Cancelled) racket-8.5 from 2022-05-02 - https://hydra.nixos.org/build/175209844
✔ racket-8.4 from 2022-04-19 - https://hydra.nixos.org/build/174123961
✔ racket-8.4 from 2022-04-18 - https://hydra.nixos.org/build/173983835
✔ racket-8.4 from 2022-04-12 - https://hydra.nixos.org/build/173402240
✔ racket-8.4 from 2022-04-05 - https://hydra.nixos.org/build/172248258
Build Status for racket.aarch64-darwin on nixpkgs/nixpkgs-unstable-aarch64-darwin
✖ (Failed) racket-8.5 from 2022-05-28 - https://hydra.nixos.org/build/178149087

Last Builds:
✖ (Failed) racket-8.5 from 2022-05-17 - https://hydra.nixos.org/build/177196691
✖ (Failed) racket-8.5 from 2022-05-09 - https://hydra.nixos.org/build/176148583
✔ racket-8.5 from 2022-05-06 - https://hydra.nixos.org/build/175802902
✔ racket-8.5 from 2022-05-02 - https://hydra.nixos.org/build/175387608
✔ racket-8.5 from 2022-05-02 - https://hydra.nixos.org/build/175210019
✔ racket-8.4 from 2022-04-19 - https://hydra.nixos.org/build/174313124
✔ racket-8.4 from 2022-04-18 - https://hydra.nixos.org/build/174039853
✔ racket-8.4 from 2022-04-13 - https://hydra.nixos.org/build/173603177
✔ racket-8.4 from 2022-04-06 - https://hydra.nixos.org/build/172391735

```

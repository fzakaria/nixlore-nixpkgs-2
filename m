From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Sat, 22 Apr 2023 16:01:38 +0000
Message-ID: <227288.c1518692659@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288#issuecomment-1518692659
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, @thielema, here comes the fallout from the packages we activated.

#### Maintained Linux packages with build failure
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/217010253) [[:penguin::x:]](https://hydra.nixos.org/build/217010206) [haskellPackages.audacity](https://hydra.nixos.org/eval/1793973?filter=haskellPackages.audacity) @thielema
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/217010203) [[:penguin::x:]](https://hydra.nixos.org/build/217010223) [haskellPackages.comfort-fftw](https://hydra.nixos.org/eval/1793973?filter=haskellPackages.comfort-fftw) @thielema
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/217010164) [[:penguin::x:]](https://hydra.nixos.org/build/217010147) [haskellPackages.med-module](https://hydra.nixos.org/eval/1793973?filter=haskellPackages.med-module) @thielema
- [ ] [[:iphone::x:]](https://hydra.nixos.org/build/217010146) [[:penguin::x:]](https://hydra.nixos.org/build/217010142) [haskellPackages.spreadsheet](https://hydra.nixos.org/eval/1793973?filter=haskellPackages.spreadsheet) @thielema
#### Maintained Linux packages with failed dependency
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/217010191) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/217010175) [haskellPackages.align-audio](https://hydra.nixos.org/eval/1793973?filter=haskellPackages.align-audio) @thielema
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/217010165) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/217010154) [haskellPackages.cutter](https://hydra.nixos.org/eval/1793973?filter=haskellPackages.cutter) @thielema
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/217010158) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/217010136) [haskellPackages.mbox-utility](https://hydra.nixos.org/eval/1793973?filter=haskellPackages.mbox-utility) @thielema
- [ ] [[:iphone::heavy_exclamation_mark:]](https://hydra.nixos.org/build/217010202) [[:penguin::heavy_exclamation_mark:]](https://hydra.nixos.org/build/217010177) [haskellPackages.sound-collage](https://hydra.nixos.org/eval/1793973?filter=haskellPackages.sound-collage) @thielema

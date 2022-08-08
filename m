From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-06
Date: Mon, 08 Aug 2022 19:45:54 +0000
Message-ID: <185426.c1208538475@nixpkgs.nixlore.dev>
In-Reply-To: <185426@nixpkgs.nixlore.dev>
References: <185426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185426#issuecomment-1208538475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.ipython` tests are broken, portably:
  https://hydra.nixos.org/build/186605987
  https://hydra.nixos.org/build/186574704
  https://hydra.nixos.org/build/186577229
  https://hydra.nixos.org/build/186537730
  maintainers: @bjornfor, @FRidh.
  (not sure why thousands of packages depend on it transitively)
- [x] `perl536Packages.CpanelJSONXS`
  https://hydra.nixos.org/build/186584479
  https://hydra.nixos.org/build/186513584
  (builds on `*-darwin`)
  Perhaps /cc @stigtsp?

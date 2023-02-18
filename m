From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] defaultPkgConfigPackages: generate assignments from meta.pkgConfigModule entries
Date: Sat, 18 Feb 2023 15:34:51 +0000
Message-ID: <216488.c1435701325@nixpkgs.nixlore.dev>
In-Reply-To: <216488@nixpkgs.nixlore.dev>
References: <216488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216488#issuecomment-1435701325
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] wrapper derivation
- [x] overrides.json that allows setting the platform stuff
- [ ] port lost pkg config entries to meta.pkgConfigModules
- [x] test if pkg-config-data.json needs to be regenerated or not
- [ ] somehow warn that pkg-config-data.json is auto->enerated
- [x] filter out aliases
- [x] warn for unnecessary default-providers.json entries
- [ ] Assess eval time impact on ofborg and hydra
- [x] Clean up and document
- [ ] Squash work on `defaultPkgConfigPackagesDataJson`
- [ ] Document updating in manual

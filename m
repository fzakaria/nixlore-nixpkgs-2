From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {indent,chayang}: Use depsBuildBuild instead of pkgsBuildBuild
Date: Tue, 10 Oct 2023 09:11:39 +0000
Message-ID: <260175.c1754782291@nixpkgs.nixlore.dev>
In-Reply-To: <260175@nixpkgs.nixlore.dev>
References: <260175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260175#issuecomment-1754782291
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They haven't been ignored, setting `pkgsBuildBuild` like they currently do also "works". `chayang` as an example:

- None:
  `Did not find pkg-config by name 'pkg-config'`
- `pkgsBuildBuild`:
  `Found pkg-config: /nix/store/2xh679pli2i3jr5jmfdn466csqwh6398-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)`
- `depsBuildBuild`:
  same as `pkgsBuildBuild`

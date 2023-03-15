From: "felipeqq2" <felipeqq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttoolbox: init at 3.7.1
Date: Wed, 15 Mar 2023 18:10:57 +0000
Message-ID: <203480.r1342103272@nixpkgs.nixlore.dev>
In-Reply-To: <203480@nixpkgs.nixlore.dev>
References: <203480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203480#pullrequestreview-1342103272
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, just need to fix the `pkgs.utf8cpp` duplication.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on linux-x86_64
- [x] executables tested on linux-x86_64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function

Reviewed-by: felipeqq2 <felipeqq2@users.noreply.github.com>

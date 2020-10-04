From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] gomplate: init at 3.8.0
Date: Sun, 04 Oct 2020 13:22:29 +0000
Message-ID: <99548.r501623191@nixpkgs.nixlore.dev>
In-Reply-To: <99548@nixpkgs.nixlore.dev>
References: <99548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99548#pullrequestreview-501623191
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

- [X] package path fits guidelines
- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64
- [X] executables tested on x86_64
- [X] `meta.description` is set and fits guidelines
- [X] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [X] `meta.maintainers` is set
- [ ] build time only dependencies are declared in `nativeBuildInputs`
- [X] source is fetched using the appropriate function
- [X] phases are respected
- [ ] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

Can you add  `meta.platforms`? Or does it come from `buildGoModule`?

##### Comments

Except that, looks good :sparkles:

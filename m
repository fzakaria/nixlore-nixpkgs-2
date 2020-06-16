From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiimms-iso-tools: init at 3.02a
Date: Tue, 16 Jun 2020 13:15:41 +0000
Message-ID: <90324.c644756950@nixpkgs.nixlore.dev>
In-Reply-To: <90324@nixpkgs.nixlore.dev>
References: <90324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90324#issuecomment-644756950
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines (another possibility would be nixpkgs/pkgs/tools/archivers/)
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86-64
- [x] executables tested on x86-64 (nixos)
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [ ] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected
- [x] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements
add a value for meta.platforms for caching with hydra

##### Comments
tested extraction of a wii iso file with wit EXTRACT (source file) (dest dir)

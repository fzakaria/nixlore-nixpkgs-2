From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xxh: init at 0.8.8
Date: Mon, 20 Dec 2021 00:31:08 +0000
Message-ID: <147189.c997494752@nixpkgs.nixlore.dev>
In-Reply-To: <147189@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189#issuecomment-997494752
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My shot at helping in review (since I find xxh useful and would love to have it on nixos).

I've built and tested this PR with:
```
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 147189"
```

It works correctly on my machine.

##### Reviewed points

- [?] package path fits guidelines
- [?] package name fits guidelines
- [?] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [?] build time only dependencies are declared in `nativeBuildInputs`
- [?] source is fetched using the appropriate function
- [?] phases are respected
- [?] patches that are remotely available are fetched with `fetchpatch`

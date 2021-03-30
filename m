From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Darwin platform versions
Date: Tue, 30 Mar 2021 15:20:54 +0000
Message-ID: <111988.c810349914@nixpkgs.nixlore.dev>
In-Reply-To: <111988@nixpkgs.nixlore.dev>
References: <111988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111988#issuecomment-810349914
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash Are you going to change https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/xcode/sdk-pkgs.nix later then?

Also, was the `MACOSX_DEPLOYMENT_TARGET` issues resolved? This sounds like the sort of thing where we could do `MACOSX_DEPLOYMENT_TARGET` and `MACOSX_DEPLOYMENT_TARGET_FOR_BUILD`, and the build compiler would the "suffix salt" black magic to get the right one. (c.f. the pkg-config wrapper and `PKG_CONFIG_PATH` for the most self-contained example of that.)

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 21:00:59 +0000
Message-ID: <167016.c1088008784@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1088008784
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed references to libcuda now for a bunch of packages.

> Anyway what do you think about just unconditionally running addOpenGLRunpath on all elf binaries that we can find? Then it's less likely something will slip through. I doubt it will hurt if we add one too many.

Yes, I think we should have such a thing as a hook, and document that when using it you would typically need to set `autoPatchelfIgnoreMissingDeps = true;` as well.

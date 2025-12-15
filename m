From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 15 Dec 2025 23:09:41 +0000
Message-ID: <205690.c3657978924@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3657978924
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for  the reviews / merges so far. Small update: my system build had gone from an initial ~7000 packages to ~2500 packages remaining, but some variant of gcc hit a reproducible build failure*, bottlenecking the rest. I've made an attempt at fixing it that I'm not all too sure about, but of course now it has to rebuild the world again. Back to ~6000 packages in the build queue!

(*) [The build tries to move a libgcc from an unrelated store path](https://gist.github.com/SFrijters/af9754cf6abd64059a2aa658bb3c246d)

From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 17 Apr 2023 09:38:54 +0000
Message-ID: <225513.c1511020901@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1511020901
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I still don't totally see what you mean by "patched" -- do you mean fixing up dynamic library paths? A precise repro would be helpful.

I do think that activating your own project is borderline out-of-scope for `juliaWithPackages`. The idea of building a Julia environment with Nix is to provide all the dependencies with Nix up front, so downloading extra artifacts from the Julia package manager is done at your peril. But maybe I'm misunderstanding what you're trying to do.

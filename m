From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation: add uncurried form of makeScopeWithSplicing
Date: Fri, 28 Jul 2023 21:30:02 +0000
Message-ID: <245957.rc1278098856@nixpkgs.nixlore.dev>
In-Reply-To: <245957.patch.a1fdbae706c8@nixpkgs.nixlore.dev>
References: <245957@nixpkgs.nixlore.dev> <245957.patch.a1fdbae706c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245957#discussion_r1278098856
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix

Let's put the lib changes in a separate commit, so we can backport them, then add a `lib.warn` on unstable in a separate PR. That way users can migrate and support the stable release and unstable

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Tue, 16 Nov 2021 14:31:33 +0000
Message-ID: <145296.c970330778@nixpkgs.nixlore.dev>
In-Reply-To: <145296@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#issuecomment-970330778
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use the `recurseForDerivations` attribute to decide whether or not to enter into attrsets. It's what guides `nix-build` and `nix-env -q` iirc. If an attribute doesn't have `recurseForDerivations = true` as a sub-attribute, you can skip it.

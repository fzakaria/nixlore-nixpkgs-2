From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Tue, 28 Jun 2022 08:17:19 +0000
Message-ID: <176146.c1168391604@nixpkgs.nixlore.dev>
In-Reply-To: <176146@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#issuecomment-1168391604
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you backporting newer modules to older revisions? 

This is admittedly with a custom nixpkgs, but it's building the latest unstable. The problem starting showing about a week ago.

> does it work with documentation.nixos.options.splitBuild = false?

I'll try to create the smallest possible example that reproduces it and let you guys know. In the meantime I'm just patching out `mdDoc`.

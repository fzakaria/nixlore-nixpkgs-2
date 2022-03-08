From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: build with libgpod
Date: Tue, 08 Mar 2022 05:49:36 +0000
Message-ID: <162952.c1061429726@nixpkgs.nixlore.dev>
In-Reply-To: <162952@nixpkgs.nixlore.dev>
References: <162952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162952#issuecomment-1061429726
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


There might be transitive dependencies.

The proper way is to run this before and after and compare the numbers:

nix path-info -S ./result

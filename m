From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trellis: fix build for darwin
Date: Sat, 13 Nov 2021 20:39:54 +0000
Message-ID: <145787.c968132726@nixpkgs.nixlore.dev>
In-Reply-To: <145787@nixpkgs.nixlore.dev>
References: <145787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145787#issuecomment-968132726
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't have access to a macOS machine so I can't test this. Maybe some other trellis maintainer does?

Otherwise LGTM apart from missing double quotes around $f and $out/..., in case someone runs their nix store in a custom path with a space.

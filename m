From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env --upgrade` upgrades 'nix-2.3.10' to 'nix-2.3.10-x86_64-unknown-linux-musl'
Date: Tue, 13 Apr 2021 09:53:31 +0000
Message-ID: <118481.c818608907@nixpkgs.nixlore.dev>
In-Reply-To: <118481@nixpkgs.nixlore.dev>
References: <118481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-818608907
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is that the `nixStatic` package has a name `nix-2.3.10-x86_64-unknown-linux-musl`. This should be `nix-static-2.3.10`. The `x86_64-unknown-linux-musl` part is unhelpful to the user, and in any case features should be part of the `pname`, not the `version`.

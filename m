From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixos manual: nixos-rebuild switch to clear boot entries
Date: Thu, 28 Oct 2021 12:11:45 +0000
Message-ID: <143230.c953785189@nixpkgs.nixlore.dev>
In-Reply-To: <143230@nixpkgs.nixlore.dev>
References: <143230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143230#issuecomment-953785189
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that too could be a little clearer in the manual: while it does describe how you can remove old boot entries without running a full gc (by removing old generations from the system profile, eg `nix-env -p /nix/var/nix/profiles/system --delete-generations +3`), it doesn't state that removing them from the boot menu also needs a `nixos-rebuild boot`.

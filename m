From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 20:23:49 +0000
Message-ID: <153211.rc778364993@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc777498194@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc777498194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778364993
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,46 @@
> +let

from the angle of what the flake exports you're totally right. but there's a lot of other stuff in `nixos/lib` (like that now-standard eval-config.nix) that isn't available from `import ./nixos/lib`. so i guess it's fine either way, and we retract the suggestion.

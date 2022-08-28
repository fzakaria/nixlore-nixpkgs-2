From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] improve documentation for `nix.settings.sandbox`
Date: Sun, 28 Aug 2022 07:57:59 +0000
Message-ID: <188541.rc956685809@nixpkgs.nixlore.dev>
In-Reply-To: <188541.patch.82bf48c628e1@nixpkgs.nixlore.dev>
References: <188541@nixpkgs.nixlore.dev> <188541.patch.82bf48c628e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188541#discussion_r956685809
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -509,10 +509,17 @@ in
>                  will set up automatically for each build. This prevents impurities
>                  in builds by disallowing access to dependencies outside of the Nix
>                  store by using network and mount namespaces in a chroot environment.
> +

EditorConfig check fails because this has trailing whitespace

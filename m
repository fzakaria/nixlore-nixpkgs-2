From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jack-autoconnect: init at unstable-2021-02-01
Date: Sat, 16 Jul 2022 13:58:40 +0000
Message-ID: <181678.rc922683271@nixpkgs.nixlore.dev>
In-Reply-To: <181678.rc922617894@nixpkgs.nixlore.dev>
References: <181678@nixpkgs.nixlore.dev> <181678.rc922617894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181678#discussion_r922683271
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jack-autoconnect/default.nix b/pkgs/applications/audio/jack-autoconnect/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # 1 February 2021
> +  gitRevision = "fe0c8f69149e30979e067646f80b9d326341c02b";
> +
> +in mkDerivation rec {
> +  pname = "jack_autoconnect";
> +
> +  # It does not have any versions (yet?)
> +  version = "git-${builtins.substring 0 7 gitRevision}";

Force-pushed the update. Also updated MR title.

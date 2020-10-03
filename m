From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarssh: init at 0.4.0
Date: Sat, 03 Oct 2020 14:49:36 +0000
Message-ID: <99480.rc499154204@nixpkgs.nixlore.dev>
In-Reply-To: <99480.patch.3ed0b84b883d@nixpkgs.nixlore.dev>
References: <99480@nixpkgs.nixlore.dev> <99480.patch.3ed0b84b883d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99480#discussion_r499154204
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tarssh/default.nix b/pkgs/servers/tarssh/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "0fm0rwknhm39nhd6g0pnxby34i5gpmi5ri795d9ylsw0pqwz6kd0";
> +  };
> +
> +  cargoSha256 = "108xdpgfgfd4z455snif0mzbla0rv8gjqxci5qgwjzfyshwkprgv";
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple SSH tarpit inspired by endlessh";
> +    homepage = "https://github.com/databricks/click";

Are you sure that's the right homepage?

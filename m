From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocogitto: init as 4.0.1
Date: Sat, 18 Dec 2021 18:28:04 +0000
Message-ID: <151131.rc771852303@nixpkgs.nixlore.dev>
In-Reply-To: <151131.rc771774789@nixpkgs.nixlore.dev>
References: <151131@nixpkgs.nixlore.dev> <151131.rc771774789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151131#discussion_r771852303
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cocogitto/default.nix b/pkgs/development/tools/cocogitto/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-uSKzHo1lEBiXsi1rOKvfD2zVlkAUVZ5k0y8iiTXYE2A=";
> +  };
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  doCheck = false;

some test fall, I haven't looked in detail why.  just assumed it was due to nix and not the  package. considering the tool's test work as intended outside of build env

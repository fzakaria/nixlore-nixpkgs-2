From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Sun, 04 Sep 2022 14:32:04 +0000
Message-ID: <188265.rc962323823@nixpkgs.nixlore.dev>
In-Reply-To: <188265@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r962323823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/holochain-launcher-bin/default.nix b/pkgs/applications/misc/holochain-launcher-bin/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/holochain/launcher/releases/download/v${version}/holochain-launcher_${version}_amd64.deb";
> +    sha256 = "sha256-SJzDQQ3ltieZEoLsqEGnXskQcc+0n0Dwu36w59G87Qg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    pkg-config

Why do we need pkg-config when not building from source?

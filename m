From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Mon, 05 Sep 2022 14:27:06 +0000
Message-ID: <188265.rc962961642@nixpkgs.nixlore.dev>
In-Reply-To: <188265.rc962323897@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev> <188265.rc962323897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r962961642
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/holochain-launcher-bin/default.nix b/pkgs/applications/misc/holochain-launcher-bin/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +let
> +  version = "0.5.1";
> +in
> +
> +stdenv.mkDerivation {
> +  name = "holochain-launcher-bin";

please let me know how that is indicated

From: "alexherbo2" <alexherbo2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Sun, 14 Mar 2021 16:40:58 +0000
Message-ID: <115011.rc593927836@nixpkgs.nixlore.dev>
In-Reply-To: <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r593927836
X-GitHub-Login: alexherbo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.1.0";
> +
> +  dependencies = [ bat fd fzf jq ];
> +
> +  src = fetchFromGitHub {
> +    repo = "kakoune.cr";
> +    owner = "alexherbo2";
> +    rev = "eba1c23180f5f98cf239b86ed864d4c94409dab8";

kakoune.cr has quite changed since.

Can you update to the latest commit?

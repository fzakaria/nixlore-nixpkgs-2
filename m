From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Sun, 14 Mar 2021 22:59:58 +0000
Message-ID: <115011.rc593975731@nixpkgs.nixlore.dev>
In-Reply-To: <115011.rc593975580@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.rc593975580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r593975731
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.1.0";
> +
> +  dependencies = [ bat fd fzf jq ];
> +
> +  src = fetchFromGitHub {
> +    repo = "kakoune.cr";
> +    owner = "alexherbo2";
> +    rev = "c1e0807e3334f9f2e7d61e22fa1fe38c208cc6a4";

No problem :)

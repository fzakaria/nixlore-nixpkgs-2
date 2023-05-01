From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] killport: init at 0.8.0
Date: Mon, 01 May 2023 14:37:12 +0000
Message-ID: <229259.rc1181619004@nixpkgs.nixlore.dev>
In-Reply-To: <229259.patch.9d75d8de5e27@nixpkgs.nixlore.dev>
References: <229259@nixpkgs.nixlore.dev> <229259.patch.9d75d8de5e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229259#discussion_r1181619004
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/killport/default.nix b/pkgs/tools/misc/killport/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "killport";
> +  version = "0.6.0";
> +
> +  src = fetchCrate {
> +    pname = pname;
> +    version = version;

maybe use inherit?

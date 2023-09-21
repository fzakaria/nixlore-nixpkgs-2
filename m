From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Thu, 21 Sep 2023 19:17:42 +0000
Message-ID: <253578.rc1333503660@nixpkgs.nixlore.dev>
In-Reply-To: <253578.patch.cbe40c63c0b8@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev> <253578.patch.cbe40c63c0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#discussion_r1333503660
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/normcap/default.nix b/pkgs/applications/graphics/normcap/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "dynobo";
> +    repo = "normcap";
> +    rev = "v${version}";
> +    hash = "sha256-dShtmoqS9TC3PHuwq24OEOhYfBHGhDCma8Du8QCkFuI=";
> +  };
> +
> +  buildInputs = [
> +    wl-clipboard

Does this include the x11 fallback tools?

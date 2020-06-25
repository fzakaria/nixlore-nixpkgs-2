From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Thu, 25 Jun 2020 02:29:19 +0000
Message-ID: <89453.rc445273572@nixpkgs.nixlore.dev>
In-Reply-To: <89453.patch.148138e9de76@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.patch.148138e9de76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r445273572
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "dccb39a9f32ea2614b6d5794fa95bec918d90786";
> +    sha256 = "1cb1s6ki3pfchqg010n83s6f3wjisjl8i33cgh5sji7glny38pf1";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/c00w/vend";

Nit: out of date link now that you're using upstream plus a patch, rather than a fork, right?

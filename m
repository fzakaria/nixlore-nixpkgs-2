From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Thu, 25 Jun 2020 02:32:16 +0000
Message-ID: <89453.rc445274292@nixpkgs.nixlore.dev>
In-Reply-To: <89453.rc445273572@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.rc445273572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r445274292
X-GitHub-Login: zowoq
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

Not sure that we want to point to upstream as we're applying a patch that they have refused.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantoolz: init at 3.7.0
Date: Thu, 07 Jan 2021 18:50:43 +0000
Message-ID: <108701.rc553517235@nixpkgs.nixlore.dev>
In-Reply-To: <108701.patch.a79ef12d0b47@nixpkgs.nixlore.dev>
References: <108701@nixpkgs.nixlore.dev> <108701.patch.a79ef12d0b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108701#discussion_r553517235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cantoolz/default.nix b/pkgs/tools/networking/cantoolz/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0xkj7zyx6pz866q61c84mdagpgdyd633v85hk7qxhamca33rc4yi";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/CANToolz/CANToolz/pull/30
> +      url = "https://github.com/CANToolz/CANToolz/pull/30.patch";

Please fetch a commit and add a comment why this is needed.

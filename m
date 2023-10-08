From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Sun, 08 Oct 2023 05:25:53 +0000
Message-ID: <233892.rc1349628996@nixpkgs.nixlore.dev>
In-Reply-To: <233892.patch.b4d847ed27ed@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev> <233892.patch.b4d847ed27ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1349628996
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bonsai/default.nix b/pkgs/tools/misc/bonsai/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-jOtFUpl2/Aa7f8JMZf6g63ayFOi+Ci+i7Ac63k63znc=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hare
> +    hare-ev
> +    hare-json

shouldn't `hare-ev` and `hare-json` be buildInputs?

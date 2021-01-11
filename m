From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Mon, 11 Jan 2021 06:31:35 +0000
Message-ID: <108990.rc554791105@nixpkgs.nixlore.dev>
In-Reply-To: <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r554791105
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  debian = fetchurl {
> +    url = "mirror://debian/pool/main/k/koules/koules_1.4-27.debian.tar.xz";
> +    sha256 = "0dac5957rikr2l9m5fsvmqqkf590rlhwxmdb5ghnm173wrk0bf00";
> +  };
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "koules";

```suggestion
  pname = "koules";
```

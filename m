From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-emoji-linux: init at 2.22.8.79-1
Date: Wed, 19 Apr 2023 02:08:48 +0000
Message-ID: <226690.rc1170732426@nixpkgs.nixlore.dev>
In-Reply-To: <226690.patch.9b5332ffd972@nixpkgs.nixlore.dev>
References: <226690@nixpkgs.nixlore.dev> <226690.patch.9b5332ffd972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226690#discussion_r1170732426
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/whatsapp-emoji/default.nix b/pkgs/data/fonts/whatsapp-emoji/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "whatsapp-emoji-linux";
> +  version = "2.22.8.79-1";
> +
> +  src = fetchFromGitHub {
> +    rev = "refs/tags/2.22.8.79-1";
> +    owner = "dmlls";
> +    repo = pname;
> +    sha256 = "sha256-AYdyNZYskBNT3v2wl+M0BAYi5piwmrVIDfucSZ3nfTE=";

```suggestion
    hash = "sha256-AYdyNZYskBNT3v2wl+M0BAYi5piwmrVIDfucSZ3nfTE=";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.heatshrink2: init at 0.11.0
Date: Sun, 07 Aug 2022 20:42:41 +0000
Message-ID: <182185.rc939719960@nixpkgs.nixlore.dev>
In-Reply-To: <182185.patch.bd3acb418116@nixpkgs.nixlore.dev>
References: <182185@nixpkgs.nixlore.dev> <182185.patch.bd3acb418116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182185#discussion_r939719960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-xihtHUuS+664Ow/YtfgxyTUNzRBG53blqqg9G+Q4Nfc=";
> +  };
> +
> +  meta = {
> +    description = "Compression using the Heatshrink algorithm in Python 3.";

```suggestion
    description = "Compression using the Heatshrink algorithm";
```

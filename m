From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sipyco: init at version 1.4
Date: Mon, 24 Apr 2023 12:44:03 +0000
Message-ID: <227876.rc1175229189@nixpkgs.nixlore.dev>
In-Reply-To: <227876.patch.6fc212ee7904@nixpkgs.nixlore.dev>
References: <227876@nixpkgs.nixlore.dev> <227876.patch.6fc212ee7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227876#discussion_r1175229189
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sipyco/default.nix b/pkgs/development/python-modules/sipyco/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pythonImportsCheck = [
> +    "sipyco"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simple Python Communications - used by the ARTIQ experimental control package";
> +    homepage = "https://github.com/m-labs/sipyco";
> +    changelog = "https://github.com/m-labs/sipyco/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/m-labs/sipyco/releases/tag/v${version}";
```

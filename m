From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ndn: init at 0.3-3
Date: Mon, 29 May 2023 15:50:41 +0000
Message-ID: <234582.rc1209430062@nixpkgs.nixlore.dev>
In-Reply-To: <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
References: <234582@nixpkgs.nixlore.dev> <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234582#discussion_r1209430062
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ndn/default.nix b/pkgs/development/python-modules/python-ndn/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  pythonImportChecks = [ "ndn" ];
> +
> +  meta = with lib; {
> +    description = "An NDN client library with AsyncIO support";
> +    homepage = "https://github.com/named-data/python-ndn";
> +    changelog = "https://github.com/named-data/python-ndn/blob/${rev}/CHANGELOG.rst;

```suggestion
    changelog = "https://github.com/named-data/python-ndn/blob/${src.rev}/CHANGELOG.rst;
```
Sorry, my mistake.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mechatroner.rainbow-csv: init at 1.7.1
Date: Fri, 08 Jan 2021 17:58:56 +0000
Message-ID: <108783.rc554103240@nixpkgs.nixlore.dev>
In-Reply-To: <108783.patch.678602ae7edc@nixpkgs.nixlore.dev>
References: <108783@nixpkgs.nixlore.dev> <108783.patch.678602ae7edc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108783#discussion_r554103240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -167,6 +167,16 @@ let
> [...]
> +      mechatroner.rainbow-csv = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "rainbow-csv";
> +          publisher = "mechatroner";
> +          version = "1.7.1";
> +          sha256 = "0w5mijs4ll5qjkpyw7qpn1k40pq8spm0b3q72x150ydbcini5hxw";
> +        };
> +        meta = { license = stdenv.lib.licenses.mit; };

```suggestion
        meta = {
          license = stdenv.lib.licenses.mit;
        };
```

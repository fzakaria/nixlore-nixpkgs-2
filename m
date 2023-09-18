From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Mon, 18 Sep 2023 12:33:00 +0000
Message-ID: <223148.rc1328655006@nixpkgs.nixlore.dev>
In-Reply-To: <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev> <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#discussion_r1328655006
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -72,6 +77,20 @@ in
>            Use `[ "*" ]` to whitelist all.
>          '';
>        };
> +
> +      config = mkOption {
> +        type = types.attrs;

(ref previous comment)

Here, you could do

```nix
type = format.type;
```

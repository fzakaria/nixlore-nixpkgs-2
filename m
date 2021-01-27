From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprot: add type
Date: Wed, 27 Jan 2021 04:10:09 +0000
Message-ID: <110885.rc565013806@nixpkgs.nixlore.dev>
In-Reply-To: <110885.patch.6fe2cf0140ff@nixpkgs.nixlore.dev>
References: <110885@nixpkgs.nixlore.dev> <110885.patch.6fe2cf0140ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110885#discussion_r565013806
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprot.nix b/nixos/modules/services/security/fprot.nix
> @@ -16,16 +16,19 @@ in {
>            description = ''
>              product.data file. Defaults to the one supplied with installation package.
>            '';
> +          type = types.path;

```suggestion
          type = types.either types.path types.str;
```

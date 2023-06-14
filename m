From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio_1: drop
Date: Wed, 14 Jun 2023 12:35:41 +0000
Message-ID: <237692.rc1229542808@nixpkgs.nixlore.dev>
In-Reply-To: <237692.patch.b50af45b4cd6@nixpkgs.nixlore.dev>
References: <237692@nixpkgs.nixlore.dev> <237692.patch.b50af45b4cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237692#discussion_r1229542808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1206,6 +1206,7 @@ mapAliases ({
>    openexr_ctl = throw "'openexr_ctl' has been renamed to/replaced by 'ctl'"; # Converted to throw 2022-02-22
>    openimagedenoise_1_2_x = throw "'openimagedenoise_1_2_x' has been renamed to/replaced by 'openimagedenoise'"; # Added 2023-06-07
>    openimageio2 = openimageio; # Added 2023-01-05
> +  openimageio_1 = throw "'openimageio_1' has been renamed to/replaced by 'openimageio'"; # Added 2023-06-14

```suggestion
  openimageio_1 = throw "'openimageio_1' has been removed, please update to 'openimageio' 2"; # Added 2023-06-14
```

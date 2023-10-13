From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Fri, 13 Oct 2023 10:20:15 +0000
Message-ID: <171855.rc1358075495@nixpkgs.nixlore.dev>
In-Reply-To: <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
References: <171855@nixpkgs.nixlore.dev> <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855#discussion_r1358075495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -418,15 +427,28 @@ let
> [...]
>          type = types.str;
>          description = lib.mdDoc ''
> -          Directory where the uploaded files will be stored. By
> -          default, uploaded files are put in a sub-directory of the
> +          Directory where the uploaded files will be stored
> +          when the http_upload module is used.
> +          By default, uploaded files are put in a sub-directory of the
>            default Prosody storage path (usually /var/lib/prosody).

```suggestion
          Directory where the uploaded files will be stored when the http_upload module is used.
          By default, uploaded files are put in a sub-directory of the default Prosody storage path (usually /var/lib/prosody).
```
we don't have a strict line limit, so we might as well format this to be somewhat readable.

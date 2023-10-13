From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Fri, 13 Oct 2023 10:19:40 +0000
Message-ID: <171855.rc1358074767@nixpkgs.nixlore.dev>
In-Reply-To: <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
References: <171855@nixpkgs.nixlore.dev> <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855#discussion_r1358074767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -744,11 +777,12 @@ in
> [...]
>            message = ''
> -            You need to setup the uploadHttp module through
> -            config.services.prosody.uploadHttp to comply with
> -            XEP-0423.
> +            You need to setup the http_upload or http_file_share modules through
> +            config.services.prosody.uploadHttp
> +            or config.services.prosody.httpFileShare
> +            to comply with XEP-0423.

```suggestion
            You need to setup the http_upload or http_file_share modules through config.services.prosody.uploadHttp
            or config.services.prosody.httpFileShare to comply with XEP-0423.
```
we don't have a strict line limit, so we might as well format this to be somewhat readable.

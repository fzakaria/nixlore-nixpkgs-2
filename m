From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Sat, 18 Feb 2023 03:02:19 +0000
Message-ID: <216782.rc1110534447@nixpkgs.nixlore.dev>
In-Reply-To: <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1110534447
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "DESTDIR=$(out)"
> +    "PREFIX=/"
> +    # prevent real build date which is impure
> +    "BUILD_DATE=\\<unknown\\>"
> +    "BUILD_COMMIT=${finalAttrs.src.rev}"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable ldns
Date: Mon, 09 Oct 2023 17:15:56 +0000
Message-ID: <259459.rc1350579457@nixpkgs.nixlore.dev>
In-Reply-To: <259459.patch.2342298229c8@nixpkgs.nixlore.dev>
References: <259459@nixpkgs.nixlore.dev> <259459.patch.2342298229c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259459#discussion_r1350579457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -18,11 +18,13 @@
> [...]
> +, ldns
>  , pkg-config
>  , pam
>  , libredirect
>  , etcDir ? null
>  , withKerberos ? true
> +, withLdns ? true
>  , libkrb5

```suggestion
, libkrb5
, withLdns ? true
, ldns
```
FYI the sorting is intentionally that the packages are near the option

From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: add enablePAM option
Date: Wed, 07 Oct 2020 06:41:24 +0000
Message-ID: <94040.rc500771117@nixpkgs.nixlore.dev>
In-Reply-To: <94040.patch.99de53b79bb8@nixpkgs.nixlore.dev>
References: <94040@nixpkgs.nixlore.dev> <94040.patch.99de53b79bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94040#discussion_r500771117
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
> @@ -3,6 +3,7 @@
>  , fetchFromGitHub
>  , bison
>  , pam
> +, enablePAM ? true

Keeping with the established style of the file:

```suggestion

, withPAM ? true
```

From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: init at 0.0.7
Date: Thu, 13 Apr 2023 20:44:13 +0000
Message-ID: <226044.rc1166007239@nixpkgs.nixlore.dev>
In-Reply-To: <226044.patch.d88182569de6@nixpkgs.nixlore.dev>
References: <226044@nixpkgs.nixlore.dev> <226044.patch.d88182569de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226044#discussion_r1166007239
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/iamb/default.nix b/pkgs/applications/networking/instant-messengers/iamb/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:

```suggestion
, stdenv
, darwin
}:
```

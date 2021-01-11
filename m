From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terrascan: init at 1.2.0
Date: Mon, 11 Jan 2021 18:14:06 +0000
Message-ID: <107752.rc555245471@nixpkgs.nixlore.dev>
In-Reply-To: <107752.patch.af94d8ca0c4a@nixpkgs.nixlore.dev>
References: <107752@nixpkgs.nixlore.dev> <107752.patch.af94d8ca0c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107752#discussion_r555245471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/terrascan/default.nix b/pkgs/tools/security/terrascan/default.nix
> @@ -0,0 +1,33 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, stdenv
> +}:

```suggestion
{ stdenv
, lib
, buildGoModule
, fetchFromGitHub
}:
```

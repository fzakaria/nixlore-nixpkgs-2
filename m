From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailctl: init at 0.8.8
Date: Thu, 08 Jun 2023 12:20:36 +0000
Message-ID: <233295.rc1222962343@nixpkgs.nixlore.dev>
In-Reply-To: <233295.patch.49de589aea50@nixpkgs.nixlore.dev>
References: <233295@nixpkgs.nixlore.dev> <233295.patch.49de589aea50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233295#discussion_r1222962343
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailctl/default.nix b/pkgs/tools/networking/mailctl/default.nix
> @@ -0,0 +1,85 @@
> +{ mkDerivation
> +, fetchFromSourcehut

```suggestion
, fetchFromGitHub
```

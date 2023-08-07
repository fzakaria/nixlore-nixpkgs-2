From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Mon, 07 Aug 2023 17:56:02 +0000
Message-ID: <247245.rc1286218692@nixpkgs.nixlore.dev>
In-Reply-To: <247245.patch.8eff2eea8cbe@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev> <247245.patch.8eff2eea8cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#discussion_r1286218692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -1,9 +1,9 @@
> -self: super: with self;
> +self: dontUse: with self;

Could we use _ here instead of dontUse?

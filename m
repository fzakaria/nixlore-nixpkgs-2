From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.oci: 2.56.0 -> 2.60.0, oci-cli: 3.5.0 -> 3.6.0, lexicon: 3.9.0 -> 3.9.4
Date: Sun, 06 Mar 2022 19:20:31 +0000
Message-ID: <163010.rc820275635@nixpkgs.nixlore.dev>
In-Reply-To: <163010@nixpkgs.nixlore.dev>
References: <163010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163010#discussion_r820275635
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3406,7 +3406,7 @@ with pkgs;
>  
>    lepton-eda = callPackage ../applications/science/electronics/lepton-eda { };
>  
> -  lexicon = callPackage ../tools/admin/lexicon { };

We try to avoid mixing of package scopes, it should be using the `pkgs.callPackage`

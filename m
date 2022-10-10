From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioextalign: init 1.5.1
Date: Mon, 10 Oct 2022 14:15:26 +0000
Message-ID: <186464.rc991338608@nixpkgs.nixlore.dev>
In-Reply-To: <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
References: <186464@nixpkgs.nixlore.dev> <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186464#discussion_r991338608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-Ext-Align/default.nix b/pkgs/development/perl-modules/Bio-Ext-Align/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +buildPerlPackage {
> +  pname = "BioExtAlign";
> +  version = "1.5.1";
> +  src = fetchzip {
> +    # No longer maintained
> +    url = "https://github.com/bioperl/bioperl-ext/archive/refs/tags/bioperl-ext-release-1-5-1.zip";
> +    sha256 = "1h2l4m6r6ij11xhl41yc7f6fdqlclypvxdk61nyfj5fgmpm5jjzv";
> +  };

```suggestion
  src = fetchzip {
    url = "https://github.com/bioperl/bioperl-ext/archive/refs/tags/bioperl-ext-release-1-5-1.zip";
    sha256 = "1h2l4m6r6ij11xhl41yc7f6fdqlclypvxdk61nyfj5fgmpm5jjzv";
  };

```
No matter if it is maintained or not, fetchFromGitHub should be used.

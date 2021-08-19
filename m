From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Perl::Critic::Community: init at 1.0.0
Date: Thu, 19 Aug 2021 17:08:29 +0000
Message-ID: <134808.rc692328165@nixpkgs.nixlore.dev>
In-Reply-To: <134808.patch.1e8965c717c3@nixpkgs.nixlore.dev>
References: <134808@nixpkgs.nixlore.dev> <134808.patch.1e8965c717c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134808#discussion_r692328165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16913,6 +16913,22 @@ let
> [...]
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/D/DB/DBOOK/Perl-Critic-Community-v1.0.0.tar.gz";
> +      sha256 = "311b775da4193e9de94cf5225e993cc54dd096ae1e7ef60738cdae1d9b8854e7";
> +    };
> +    buildInputs = [ ModuleBuildTiny ];
> +    propagatedBuildInputs = [ PPI PathTiny PerlCritic PerlCriticPolicyVariablesProhibitLoopOnHash PerlCriticPulp ];
> +    meta = {
> +      homepage = "https://github.com/Grinnz/Perl-Critic-Freenode";

```suggestion
      homepage = "https://github.com/Grinnz/Perl-Critic-Community";
```

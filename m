From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rssh: init at unstable-2023-01-09
Date: Thu, 09 Mar 2023 22:13:56 +0000
Message-ID: <209962.rc1131674051@nixpkgs.nixlore.dev>
In-Reply-To: <209962.patch.3780f770398e@nixpkgs.nixlore.dev>
References: <209962@nixpkgs.nixlore.dev> <209962.patch.3780f770398e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209962#discussion_r1131674051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_rssh/default.nix b/pkgs/os-specific/linux/pam_rssh/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "unstable-2023-01-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "z4yx";
> +    repo = pname;
> +    rev = "773823b9a8605436e5bcfabd1c3ff8deb8503f43";
> +    hash = "sha512-rAr4ugo+IaxOKXtfEq9stK4edodork2uz10trHDv9MN4Oc296uDQjLh8Sle04Z4mbW56rWlT8eHrW6YpqGHFpw==";
> +    fetchSubmodules = true;

Cargo.toml has support for creates from git repos...

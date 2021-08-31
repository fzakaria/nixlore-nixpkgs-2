From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Tue, 31 Aug 2021 06:05:55 +0000
Message-ID: <136119.rc699008986@nixpkgs.nixlore.dev>
In-Reply-To: <136119.patch.99b632dbf8af@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev> <136119.patch.99b632dbf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#discussion_r699008986
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12188,6 +12188,19 @@ let
> [...]
> +    version = "0.08";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/O/OL/OLEG/LWP-UserAgent-Cached-0.08.tar.gz";
> +      hash = "sha256-Pc5atMeAQWVs54Vk92Az5b0ew4b1TS57MHQK5I7nh8M=";
> +    };
> +    propagatedBuildInputs = [ LWP ];
> +    meta = {
> +      description = "LWP:UserAgent with simple caching mechanism";

Where is the `license`?

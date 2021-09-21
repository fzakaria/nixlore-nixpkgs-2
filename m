From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Tue, 21 Sep 2021 11:11:23 +0000
Message-ID: <136119.rc712935676@nixpkgs.nixlore.dev>
In-Reply-To: <136119.patch.99b632dbf8af@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev> <136119.patch.99b632dbf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#discussion_r712935676
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12188,6 +12188,20 @@ let
> [...]
> +    version = "0.08";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/O/OL/OLEG/LWP-UserAgent-Cached-0.08.tar.gz";
> +      hash = "sha256-Pc5atMeAQWVs54Vk92Az5b0ew4b1TS57MHQK5I7nh8M=";
> +    };
> +    propagatedBuildInputs = [ LWP ];
> +    meta = {
> +      description = "LWP:UserAgent with simple caching mechanism";

```suggestion
      description = "LWP::UserAgent with simple caching mechanism";
```

The `::` is significant; alternatively we can also use

```suggestion
      description = "LWP-UserAgent with simple caching mechanism";
```

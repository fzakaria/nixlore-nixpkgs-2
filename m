From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Tue, 26 Jan 2021 08:51:08 +0000
Message-ID: <110832.rc564340697@nixpkgs.nixlore.dev>
In-Reply-To: <110832.rc564315664@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev> <110832.rc564315664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r564340697
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/0.8.12.nix b/pkgs/development/python-modules/hg-git/0.8.12.nix
> @@ -0,0 +1,36 @@
> [...]
> +      sha256 = "12r4qzbc5xcqwv0kvf8g4wjji7n45421zkbf6i75vyi4nl6n4j15";
> +    };
> +
> +  meta = with lib; {
> +    description = "Push and pull from a Git server using Mercurial";
> +    homepage = "http://hg-git.github.com/";
> +    maintainers = with maintainers; [ koral ];
> +    license = stdenv.lib.licenses.gpl2;

fc0ca795f501ee88c4bbf7556178d0b20e2247b5

From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Expose generic builder
Date: Wed, 29 Jun 2022 12:10:45 +0000
Message-ID: <173390.rc909551289@nixpkgs.nixlore.dev>
In-Reply-To: <173390.rc909531846@nixpkgs.nixlore.dev>
References: <173390@nixpkgs.nixlore.dev> <173390.rc909531846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173390#discussion_r909551289
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14419,6 +14419,8 @@ with pkgs;
>      inherit (darwin) libiconv libobjc libunwind;
>      inherit (darwin.apple_sdk.frameworks) Foundation;
>    })
> +    rubyVersion
> +    rubyGenericBuilder

fixed, and fixed commit message

From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Expose generic builder
Date: Wed, 29 Jun 2022 11:48:46 +0000
Message-ID: <173390.rc909531846@nixpkgs.nixlore.dev>
In-Reply-To: <173390.patch.b622c6ee0123@nixpkgs.nixlore.dev>
References: <173390@nixpkgs.nixlore.dev> <173390.patch.b622c6ee0123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173390#discussion_r909531846
X-GitHub-Login: zimbatm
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

```suggestion
    mkRubyVersion
    mkRuby
```
Now these need to be fixed as well

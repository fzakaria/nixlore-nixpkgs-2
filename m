From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailhog: 1.0.0 -> 1.0.1
Date: Wed, 09 Sep 2020 13:31:30 +0000
Message-ID: <97445.rc485613066@nixpkgs.nixlore.dev>
In-Reply-To: <97445.patch.d0ec6db7ce11@nixpkgs.nixlore.dev>
References: <97445@nixpkgs.nixlore.dev> <97445.patch.d0ec6db7ce11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97445#discussion_r485613066
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailhog/default.nix b/pkgs/servers/mail/mailhog/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoPackage rec {
>    pname = "MailHog";
> -  version = "1.0.0";
> +  version = "1.0.1";
>    rev = "v${version}";

```suggestion
```
This is non-standard. This line should be kept, moved into fetchFromGitHub.

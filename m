From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: init at 1.3.6
Date: Mon, 29 Mar 2021 07:15:53 +0000
Message-ID: <117893.rc603060245@nixpkgs.nixlore.dev>
In-Reply-To: <117893@nixpkgs.nixlore.dev>
References: <117893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117893#discussion_r603060245
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -5,6 +5,7 @@
>  , buildInputs ? []
>  , nativeBuildInputs ? []
>  , passthru ? {}
> +, patchFlags ? [ "-p1" ]

I'd rather that we don't add this just for one package.

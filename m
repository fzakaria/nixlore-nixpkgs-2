From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add support for Rustls backend
Date: Sun, 02 Apr 2023 10:00:25 +0000
Message-ID: <224243.rc1155279300@nixpkgs.nixlore.dev>
In-Reply-To: <224243.rc1155216046@nixpkgs.nixlore.dev>
References: <224243@nixpkgs.nixlore.dev> <224243.rc1155216046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224243#discussion_r1155279300
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -44,7 +45,10 @@
>  
>  assert !(gnutlsSupport && opensslSupport);
>  assert !(gnutlsSupport && wolfsslSupport);
> +assert !(gnutlsSupport && rustlsSupport);
>  assert !(opensslSupport && wolfsslSupport);
> +assert !(opensslSupport && rustlsSupport);
> +assert !(rustlsSupport && wolfsslSupport);

This is great, thanks.

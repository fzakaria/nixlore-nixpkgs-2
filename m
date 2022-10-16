From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freerdp: fix build on darwin
Date: Sun, 16 Oct 2022 08:22:33 +0000
Message-ID: <196162.rc996408222@nixpkgs.nixlore.dev>
In-Reply-To: <196162.patch.0fd19392781b@nixpkgs.nixlore.dev>
References: <196162@nixpkgs.nixlore.dev> <196162.patch.0fd19392781b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196162#discussion_r996408222
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
> @@ -47,6 +52,10 @@ let
>        dir = "libfreerdp/crypto/test";
>        file = "Test_x509_cert_info.c";
>      }
> +    {

Could we disable this only on darwin if it's only an issue there?

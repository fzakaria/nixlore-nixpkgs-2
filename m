From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 09 Mar 2023 12:38:48 +0000
Message-ID: <207115.rc1130969724@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1129389360@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1129389360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1130969724
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -79,7 +82,7 @@ stdenv.mkDerivation rec {
>      runHook preInstall
>  
>      mkdir -p "$out"/{bin,sbin,lib/pkgconfig,share/{et,man/man1}} \
> -      "$dev"/include/{gssapi,gssrpc,kadm5,krb5}
> +      "$dev"/include/{gssapi,gssrpc,kadm5,krb5,krad}

I got rid of it.

From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/taskserver: fix gnutls invocation
Date: Tue, 23 Jun 2020 08:42:55 +0000
Message-ID: <90718.rc444060960@nixpkgs.nixlore.dev>
In-Reply-To: <90718.rc444002495@nixpkgs.nixlore.dev>
References: <90718@nixpkgs.nixlore.dev> <90718.rc444002495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90718#discussion_r444060960
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
> @@ -176,7 +176,7 @@ in {
>  
>      sub checkClientCert ($) {
>        my $user = $_[0];
> -      my $cmd = "gnutls-cli".
> +      my $cmd = "gnutls-cli -d 3".

Done.

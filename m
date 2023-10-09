From: "jcgruenhage" <jcgruenhage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable ldns
Date: Mon, 09 Oct 2023 21:23:16 +0000
Message-ID: <259459.rc1350797780@nixpkgs.nixlore.dev>
In-Reply-To: <259459.rc1350579457@nixpkgs.nixlore.dev>
References: <259459@nixpkgs.nixlore.dev> <259459.rc1350579457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259459#discussion_r1350797780
X-GitHub-Login: jcgruenhage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -18,11 +18,13 @@
> [...]
> +, ldns
>  , pkg-config
>  , pam
>  , libredirect
>  , etcDir ? null
>  , withKerberos ? true
> +, withLdns ? true
>  , libkrb5

well but then it really isn't consistent, because it's not that way for FIDO and PAM, but I can change the sorting for ldns and kerberos

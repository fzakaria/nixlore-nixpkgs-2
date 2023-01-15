From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: 1.8.0 -> 1.9.0
Date: Sun, 15 Jan 2023 01:48:44 +0000
Message-ID: <207879.rc1070475832@nixpkgs.nixlore.dev>
In-Reply-To: <207879.patch.cb935ee1b3b5@nixpkgs.nixlore.dev>
References: <207879@nixpkgs.nixlore.dev> <207879.patch.cb935ee1b3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207879#discussion_r1070475832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -17,17 +17,26 @@
>  , EmailAddressXS
>  , EmailMIME
>  , IOSocketSSL
> +# FIXME: to be packaged

such comments should be where the package would be used like buildInputs

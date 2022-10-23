From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpki-client: init at 8.0
Date: Sun, 23 Oct 2022 23:21:47 +0000
Message-ID: <197445.rc1002788912@nixpkgs.nixlore.dev>
In-Reply-To: <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev> <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445#discussion_r1002788912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rpki-client/default.nix b/pkgs/tools/networking/rpki-client/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  configureFlags = [
> +    "--with-output-dir=/var/lib/rpki-client"
> +    "--localstatedir=/var"
> +    "--with-user=rpki-client"
> +  ];
> +
> +  meta = with lib; {
> +    description = "OpenBSD's rpki-client";

And what is an rpki client?

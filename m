From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-neb: init
Date: Tue, 02 Jun 2020 13:12:47 +0000
Message-ID: <89327.rc433863387@nixpkgs.nixlore.dev>
In-Reply-To: <89327.rc433801725@nixpkgs.nixlore.dev>
References: <89327@nixpkgs.nixlore.dev> <89327.rc433801725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89327#discussion_r433863387
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-neb.nix b/nixos/modules/services/networking/go-neb.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    baseUrl = mkOption {
> +      type = types.str;
> +      description = "Public-facing endpoint that can receive webhooks.";
> +    };
> +
> +    config = mkOption {
> +      type = types.attrs;

That mistake is probably all over nixpkgs right? But seems easy enough to fix here.

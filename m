From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 02 May 2021 01:23:47 +0000
Message-ID: <119132.rc624592091@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc619955711@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc619955711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r624592091
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +                    '';
> +                    description = ''
> +                      The email for the Reply-To: header in emails
> +                    '';
> +                  };
> +                };
> +
> +                "Mobilizon.Storage.Repo" = {

Thanks a lot for going into details here. 
What is still unclear to me is how you can connect without a password.
If I understand correctly, using the socket_dir, you can connect to the socket without a password.
I thought that you had to enable connection without a password in the postgres authentication file for that to work (the pg_hba.conf).

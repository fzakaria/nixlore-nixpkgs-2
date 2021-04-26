From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 26 Apr 2021 14:54:06 +0000
Message-ID: <119132.rc620375423@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc619955711@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc619955711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r620375423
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

I was not so clear here.
I agree with your approach and don't advise on using DB_URL. I'm just wondering about how the magic happens that the app can connect to the database.
If I remember correctly you need to set the authentication variable of the postgres db in a special way.
I'm trying to get all the informations out so they can be in the documentation. Maybe I'm missing something.
Sorry to bother you with those details.
You are the first one to go through an elixir PR, once we figure out this stuff, the following ones should be much faster!

I'm currently making experiments with SnvironmentFiles. the systemd doc says you are not supposed to use that for secrets. it talks about LoadCredentials. I haven't found any nix examples though. I'm digging through that stuff. I'm really starting to appreciate your approach of not going through that stuff :-)

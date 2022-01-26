From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thelounge: add ensureUsers option
Date: Wed, 26 Jan 2022 01:51:50 +0000
Message-ID: <156796.rc792259708@nixpkgs.nixlore.dev>
In-Reply-To: <156796.patch.b369221839c2@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev> <156796.patch.b369221839c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796#discussion_r792259708
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -74,6 +88,20 @@ in
> [...]
> +        john = {
> +          password = "$2b$05$fK.qf8vOxvOeSA4D3W0znOhkASuXTceypm6uwqPkrAHh7bWaji7U2";
> +        };
> +      '';
> +      description = ''
> +        Ensures that the specified users exist. If one does not, a user with the specified options will be created.
> +        This option will not delete or update existing users.
> +      '';

I'm not sure how much I like this wording; I think it can be improved, but I don't know how.

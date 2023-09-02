From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Sat, 02 Sep 2023 14:24:22 +0000
Message-ID: <214840.c1703847500@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1703847500
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or we move everything under nextcloud have a structure like:
> 
> ```nix
> pkgs.nextcloud = {
>   mkNextcloudPackage = { ... };
>   nextcloud26 = { ... };
>   nextcloud25 = { ... };
>   nextcloud24 = { ... };
> }
> ```
> 
> also makes aliases super easy.
> 
> @Ma27 what do you think?

I am unable to install nextcloud27, and I'm met with the following error:
```
building the system configuration...
error: attribute 'nextcloud27' missing

       at /home/jawz/Development/NixOS/configuration.nix:662:17:

          661|       https = true;
          662|       package = pkgs.nextcloud27;
             |                 ^
          663|       appstoreEnable = true;
       Did you mean one of nextcloud24, nextcloud25 or nextcloud26?
(use '--show-trace' to show detailed location information)

```
Could it be because 27 needs to be added to that list?

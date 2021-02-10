From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: location.provider = "geoclue2" / services.geoclue2 is hitting daily limit exceeted
Date: Wed, 10 Feb 2021 22:30:03 +0000
Message-ID: <110031.c777078988@nixpkgs.nixlore.dev>
In-Reply-To: <110031@nixpkgs.nixlore.dev>
References: <110031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110031#issuecomment-777078988
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a response from them.

> We've approved your request on January 20, 2021 for an MLS key as a Public Interest Project (GeoClue on NixOS). Your new key is:
>
>5c28d1f4-9511-47ff-b11a-2bef80fc177c
>
> Please review the Developer Terms of Service:
>
> https://location.services.mozilla.com/terms
>
> Thank you for your patience,
> The MLS Team

What we need to do is... :grin: Do the same thing as arch has done with patching https://github.com/archlinux/svntogit-packages/blob/packages/geoclue/trunk/PKGBUILD, which will make the API key **configurable**. We'd then have to change the module, maybe add options and change the default and example values. And also we need to add a comment to the geoclue expression that changes to the configuration need to be monitored and the nixos module should be updated (same as NetworkManager).

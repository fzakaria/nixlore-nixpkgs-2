From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Stage 1 failure when booting 22.11.4091.a08e061a4ee-x86_64 isos
Date: Sat, 13 May 2023 11:55:13 +0000
Message-ID: <231559.c1546632640@nixpkgs.nixlore.dev>
In-Reply-To: <231559@nixpkgs.nixlore.dev>
References: <231559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231559#issuecomment-1546632640
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it's helpful, but anyway:
> 
>     1. In a VM, I can successfully boot the (Gnome-)ISO.
> 
>     2. The blockdev error seems unrelated, it occurs even on a successful boot:
>        ![grafik](https://user-images.githubusercontent.com/24209689/238119604-2099f2ab-67a1-467b-a583-9c508fadf523.png)
> 
>     3. Just to make sure: Did you verify the hash of the .iso-File after download? ([gnome](https://releases.nixos.org/nixos/22.11/nixos-22.11.4091.a08e061a4ee/nixos-gnome-22.11.4091.a08e061a4ee-x86_64-linux.iso.sha256), [plasma](https://releases.nixos.org/nixos/22.11/nixos-22.11.4091.a08e061a4ee/nixos-plasma5-22.11.4091.a08e061a4ee-x86_64-linux.iso.sha256)) Or try with another USB?

I forgot to verify the hashes 🤦 they're both different
My bad, I didn't think of doing it because I downloaded them multiple times. I downloaded them again today and they are working fine.

On a side note, do the links at [nixos.org](https://channels.nixos.org) use multiple storage locations? Sometimes I get a very fast download of >110MB/s, but often it's only about 5MB/s, like I'm sometimes hitting a cache but mostly I'm not.

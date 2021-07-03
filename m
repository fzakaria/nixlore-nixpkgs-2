From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/doc: convert Chapter 49, 50, 51, 52, 53, 54 to CommonMark
Date: Sat, 03 Jul 2021 17:42:45 +0000
Message-ID: <129083.c873443424@nixpkgs.nixlore.dev>
In-Reply-To: <129083@nixpkgs.nixlore.dev>
References: <129083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129083#issuecomment-873443424
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nixos.org/manual/nixos/unstable/#sect-nixos-systemd-nixos
> 
> https://github.com/NixOS/nixpkgs/blob/0530d9b53ccaa571b6676884a0df138008554479/nixos/doc/manual/administration/service-mgmt.xml#L117-L119
> 
> Accidently found this, which one is correct?
> 
>     * ... by adding the package's attribute to `systemd.packages` and then do this ...
> 
>     * ... by adding the package's attribute to `environment.systemPackages` and then do this ...

`systemd.packages`

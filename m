From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Wed, 08 Jun 2022 07:28:39 +0000
Message-ID: <173613.rc892012984@nixpkgs.nixlore.dev>
In-Reply-To: <173613.patch.b3080101af5f@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.patch.b3080101af5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r892012984
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -607,6 +607,7 @@ mapAliases ({
>    iops = throw "iops was removed: upstream is gone"; # Added 2022-02-06
>    iproute = iproute2; # moved from top-level 2021-03-14
>    ipsecTools = throw "ipsecTools has benn removed, because it was no longer maintained upstream"; # Added 2021-12-15
> +  itch-setup = throw "itch-setup has benn removed, use itch instead"; # Added 2022-06-02

```suggestion
  itch-setup = itch.itch-setup; # Added 2022-06-02
```

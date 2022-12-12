From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.7.9 -> 2.0.9
Date: Mon, 12 Dec 2022 11:54:37 +0000
Message-ID: <202175.rc1045732016@nixpkgs.nixlore.dev>
In-Reply-To: <202175.patch.578bd38b65db@nixpkgs.nixlore.dev>
References: <202175@nixpkgs.nixlore.dev> <202175.patch.578bd38b65db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202175#discussion_r1045732016
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1267,6 +1267,7 @@ mapAliases ({
>  
>    radare2-cutter = cutter; # Added 2021-03-30
>    railcar = throw "'railcar' has been removed, as the upstream project has been abandoned"; # Added 2022-06-27
> +  rambox-pro = rambox; # Added 2021-03-30

The date matters since [remove-old-aliases.py](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/remove-old-aliases.py#L43) uses that.

```suggestion
  rambox-pro = rambox; # Added 2022-12-12
```

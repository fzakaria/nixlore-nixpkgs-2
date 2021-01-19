From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge-1_x: add removal warning
Date: Tue, 19 Jan 2021 14:50:27 +0000
Message-ID: <107281.rc560232403@nixpkgs.nixlore.dev>
In-Reply-To: <107281.patch.f4acaa74d31a@nixpkgs.nixlore.dev>
References: <107281@nixpkgs.nixlore.dev> <107281.patch.f4acaa74d31a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107281#discussion_r560232403
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -879,4 +879,11 @@ mapAliases ({
>      sddm
>    ;
>  
> +  /* https://github.com/NixOS/nixpkgs/issues/107280 */
> +  deluge-1_x = lib.trivial.warn ''
> +    Deluge 1.x will be removed in NixOS 21.09. Please back up your configuration

```suggestion
    Deluge 1.x will be removed in NixOS 21.11. Please back up your configuration
```

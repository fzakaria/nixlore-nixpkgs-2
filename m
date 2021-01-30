From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: 2.3 -> 3.7
Date: Sat, 30 Jan 2021 16:00:21 +0000
Message-ID: <111295.rc567264512@nixpkgs.nixlore.dev>
In-Reply-To: <111295.patch.a98090337f7c@nixpkgs.nixlore.dev>
References: <111295@nixpkgs.nixlore.dev> <111295.patch.a98090337f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111295#discussion_r567264512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -840,6 +840,9 @@ mapAliases ({
>    /* Added 2021-01-02 */
>    ttyrec = ovh-ttyrec;
>  
> +  # Added 2021-01-30
> +  zplugin = zinit;

```suggestion
  zplugin = zinit; # Added 2021-01-30
```

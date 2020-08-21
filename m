From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescuetime: 2.16.2.1 -> 2.16.3.1
Date: Fri, 21 Aug 2020 16:08:15 +0000
Message-ID: <95883.rc474791957@nixpkgs.nixlore.dev>
In-Reply-To: <95883.patch.4315835d63aa@nixpkgs.nixlore.dev>
References: <95883@nixpkgs.nixlore.dev> <95883.patch.4315835d63aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95883#discussion_r474791957
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rescuetime/default.nix b/pkgs/applications/misc/rescuetime/default.nix
> @@ -1,19 +1,20 @@
> [...]
> -      sha256 = "17gjiwf0qbh1zbrxxsilnpg0qxy5kdpqxlnl28namp671rv0aic8";
> +      url = "https://www.rescuetime.com/installers/rescuetime_${version}_amb64.deb";
> +      sha256 = "05qs6wbc3705z8w9c3n83m4j8xfmzm673lyh5j95x1ak5czkrphk";
>      };
>  in mkDerivation {
>    # https://www.rescuetime.com/updates/linux_release_notes.html
> -  name = "rescuetime-2.16.2.1";
> +  name = "rescuetime-${version}";

```suggestion
  inherit version;
  pname = "rescuetime";
```

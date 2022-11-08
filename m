From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdr-plus: Drop
Date: Tue, 08 Nov 2022 21:13:38 +0000
Message-ID: <200262.rc1017118384@nixpkgs.nixlore.dev>
In-Reply-To: <200262.patch.f9654f451e5a@nixpkgs.nixlore.dev>
References: <200262@nixpkgs.nixlore.dev> <200262.patch.f9654f451e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200262#discussion_r1017118384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -601,6 +601,7 @@ mapAliases ({
>    hardlink = throw "hardlink was merged into util-linux since 2019-06-14."; # Added 2022-08-12
>    inherit (harePackages) hare harec; # Added 2022-08-10
>    hawkthorne = throw "hawkthorne has been removed because it depended on a broken version of love"; # Added 2022-01-15
> +  hdr-plus = throw "hdr-plus has been removed: unmaintained, original reason for inclusion is no more"; # Added 2022-11-08

```suggestion
  hdr-plus = throw "hdr-plus has been removed because it unmaintained, often breaks and no longer consumed as a dependency"; # Added 2022-11-08
```

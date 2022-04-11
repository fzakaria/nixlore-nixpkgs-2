From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4-0: remove
Date: Mon, 11 Apr 2022 09:52:46 +0000
Message-ID: <162881.rc847147953@nixpkgs.nixlore.dev>
In-Reply-To: <162881.patch.ae75c14f83b2@nixpkgs.nixlore.dev>
References: <162881@nixpkgs.nixlore.dev> <162881.patch.ae75c14f83b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162881#discussion_r847147953
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -89,6 +89,7 @@ mapAliases ({
>    aucdtect = throw "aucdtect: Upstream no longer provides download urls"; # Added 2020-12-26
>    avldrums-lv2 = x42-avldrums; # Added 2020-03-29
>    avxsynth = throw "avxsynth was removed because it was broken"; # Added 2021-05-18
> +  awesome-4-0 = throw "'awesome-4-0' has been renamed to/replaced by 'awesome'"; # Added 2022-03-05

```suggestion
  awesome-4-0 = awesome; # Added 2022-03-05
```
we don't need a throw here, since an alias would suffice

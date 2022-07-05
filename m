From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-folders: init at 1.12.0
Date: Tue, 05 Jul 2022 01:03:17 +0000
Message-ID: <179933.rc913313271@nixpkgs.nixlore.dev>
In-Reply-To: <179933.patch.2126944e0942@nixpkgs.nixlore.dev>
References: <179933@nixpkgs.nixlore.dev> <179933.patch.2126944e0942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179933#discussion_r913313271
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/papirus-folders/default.nix b/pkgs/data/misc/papirus-folders/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "papirus-folders";
> +    rev = "v${version}";
> +    sha256 = "sha256-ZZMEZCWO+qW76eqa+TgxWGVz69VkSCPcttLoCrH7ppY=";
> +  };
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    description = "Change the color of folders in Papirus icon theme";
```

Short `description`s are useful because some nix search options show them.

The `longDescription` is mostly optional but recommended, whereas short `description` are "mandatory" (not in the sense of the expression does not evaluate without them, but on the sense it is a required practice).

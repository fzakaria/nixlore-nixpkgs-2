From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Sun, 21 May 2023 16:58:08 +0000
Message-ID: <154261.rc1199797824@nixpkgs.nixlore.dev>
In-Reply-To: <154261.patch.fc6648afed3a@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev> <154261.patch.fc6648afed3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#discussion_r1199797824
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    patches = [
> +      # add entry point
> +      (fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/maubot/maubot/pull/146.patch";
> +        sha256 = "0yn5357z346qzy5v5g124mgiah1xsi9yyfq42zg028c8paiw8s8x";
> +      })
> +      ./allow-building-plugins-from-nix-store.patch

Usually, these are in a separate dir.

```suggestion
      ./patches/allow-building-plugins-from-nix-store.patch
```

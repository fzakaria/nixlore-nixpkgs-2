From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.caffeine: 2020-03-13 -> 37
Date: Mon, 07 Dec 2020 15:28:09 +0000
Message-ID: <106254.rc537596228@nixpkgs.nixlore.dev>
In-Reply-To: <106254.patch.1b14ecd3752f@nixpkgs.nixlore.dev>
References: <106254@nixpkgs.nixlore.dev> <106254.patch.1b14ecd3752f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106254#discussion_r537596228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/caffeine/default.nix b/pkgs/desktops/gnome-3/extensions/caffeine/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "37";
>  
>    src = fetchFromGitHub {
>      owner = "eonpatapon";
>      repo = "gnome-shell-extension-caffeine";
> -    rev = "f25fa5cd586271f080c2304d0ad1273b55e864f5";
> -    sha256 = "12a76g1ydw677pjnj00r3vw31k4xybc63ynqzx3s4g0wi6lipng7";
> +    rev = "v37";

```suggestion
    rev = "v${version}";
```

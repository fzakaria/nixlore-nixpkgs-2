From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Chili sddm theme
Date: Sun, 02 Jul 2023 15:22:03 +0000
Message-ID: <224352.rc1249572441@nixpkgs.nixlore.dev>
In-Reply-To: <224352.patch.ab01576cb157@nixpkgs.nixlore.dev>
References: <224352@nixpkgs.nixlore.dev> <224352.patch.ab01576cb157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224352#discussion_r1249572441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/chili-sddm/default.nix b/pkgs/data/themes/chili-sddm/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    license = licenses.gpl3;
> +    maintainers = with lib.maintainers; [ sents ];
> +    homepage = "https://github.com/MarianArlt/sddm-chili";
> +    description = "The chili login theme for SDDM";
> +    longDescription = ''
> +      Chili is hot, just like a real chili! Spice up the login experience for your users, your family and yourself. Chili reduces all the clutter and leaves you with a clean, easy to use, login interface with a modern yet classy touch.

```suggestion
      Chili is hot, just like a real chili!
      Spice up the login experience for your users, your family and yourself.
      Chili reduces all the clutter and leaves you with a clean, easy to use, login interface with a modern yet classy touch.
```

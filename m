From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Mon, 18 Jan 2021 11:39:51 +0000
Message-ID: <109735.rc559505914@nixpkgs.nixlore.dev>
In-Reply-To: <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev> <109735.patch.596e02c65552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#discussion_r559505914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -0,0 +1,119 @@
> [...]
> +    install -d $out/share/fcitx5/inputmethod
> +    install -d $out/lib/fcitx5
> +    ../scripts/install_fcitx5
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Fcitx5 Module of A Japanese Input Method for Chromium OS, Windows, Mac and Linux (the Open Source Edition of Google Japanese Input)";

```suggestion
    description = "Fcitx5 Module of A Japanese Input Method for Chromium OS, Windows, Mac and Linux (the Open Source Edition of Google Japanese Input)";
```

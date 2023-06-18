From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sun, 18 Jun 2023 02:21:45 +0000
Message-ID: <216003.rc1233175909@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215049959@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215049959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233175909
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    substituteInPlace "$out/share/applications/input-leap.desktop" --replace "Exec=input-leap" "Exec=$out/bin/input-leap"
> +  '';
> +
> +  meta = {
> +    description = "Open-source KVM software";
> +    longDescription = ''
> +      Input Leap is software that mimics the functionality of a KVM switch.
> +    '';

`longDescription` is optional

A __good__ `longDescription` is never discouraged.

A __bad__ `longDescription` is discouraged.

From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pitch-black: init at unstable-2019-07-23
Date: Wed, 16 Feb 2022 00:26:01 +0000
Message-ID: <156622.rc807430677@nixpkgs.nixlore.dev>
In-Reply-To: <156622.patch.bfd390de10c5@nixpkgs.nixlore.dev>
References: <156622@nixpkgs.nixlore.dev> <156622.patch.bfd390de10c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156622#discussion_r807430677
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pitch-black/default.nix b/pkgs/data/themes/pitch-black/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rm LICENSE README.md
> +    mkdir -p $out/share
> +    mv GTK $out/share/themes
> +    mv * $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Pitch-Black theme is a dark plasma theme built with usability in mind and it looks great.";

There shouldn't be a dot at the end of this, and it shouldn't start with the package name.  See [contributing.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes).
```suggestion
    description = "A dark plasma theme built with usability in mind";
```
The last part also seems a bit subjective

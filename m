From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyp2mat: init at 0.0.17
Date: Thu, 06 Aug 2020 04:46:28 +0000
Message-ID: <94765.rc466143336@nixpkgs.nixlore.dev>
In-Reply-To: <94765.patch.4390d9b9f188@nixpkgs.nixlore.dev>
References: <94765@nixpkgs.nixlore.dev> <94765.patch.4390d9b9f188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94765#discussion_r466143336
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hyp2mat/default.nix b/pkgs/applications/science/electronics/hyp2mat/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  configureFlags = [ "--enable-library" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Import Hyperlynx Boardsim files to openEMS, an open source 3D full-wave electromagnetic field solver";
> +    homepage = https://github.com/koendv/hyp2mat;
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

It looks like it is gpl3 or later https://github.com/koendv/hyp2mat/blob/b15f749849610066e6c09da5b5e3f97e3317ba8a/src/hyp2mat.cc#L10

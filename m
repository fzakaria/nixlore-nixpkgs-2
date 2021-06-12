From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Sat, 12 Jun 2021 21:56:23 +0000
Message-ID: <126569.rc650440239@nixpkgs.nixlore.dev>
In-Reply-To: <126569.patch.d68139154c08@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.patch.d68139154c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r650440239
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/flowblade/default.nix b/pkgs/applications/video/flowblade/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Multitrack Non-Linear Video Editor";
> +    homepage = "https://github.com/jliljebl/flowblade";
> +    license = with licenses; [ gpl3Plus gpl2Plus ];

```suggestion
    license = with licenses; [ gpl3Plus ];
```

gpl2Plus are only some files. so we can use them as gpl3Plus and that is the license of the complete package

https://github.com/jliljebl/flowblade/blob/master/flowblade-trunk/copyrights

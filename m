From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picom-allusive: init for 0.3.1
Date: Sun, 01 Oct 2023 11:17:52 +0000
Message-ID: <257979.rc1342119768@nixpkgs.nixlore.dev>
In-Reply-To: <257979.patch.77c0a4caaf7b@nixpkgs.nixlore.dev>
References: <257979@nixpkgs.nixlore.dev> <257979.patch.77c0a4caaf7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257979#discussion_r1342119768
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-allusive.nix b/pkgs/applications/window-managers/picom/picom-allusive.nix
> @@ -0,0 +1,24 @@
> [...]
> +  postInstall = ''
> +    chmod +x $out/bin/picom-trans
> +  '' + oldAttrs.postInstall;
> +
> +  meta = with lib; {
> +    description = "A fork of picom featuring improved animations and other features";
> +    homepage = "https://github.com/allusive-dev/picom-allusive";
> +    licenses = with licenses; [ mit mpl20 ];

here you go
```suggestion
    license = with licenses; [ mit mpl20 ];
```

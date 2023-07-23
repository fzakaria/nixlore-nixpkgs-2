From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonfire-nvr: init at 0.7.6
Date: Sun, 23 Jul 2023 22:40:10 +0000
Message-ID: <243261.rc1271570465@nixpkgs.nixlore.dev>
In-Reply-To: <243261.patch.045220244eb3@nixpkgs.nixlore.dev>
References: <243261@nixpkgs.nixlore.dev> <243261.patch.045220244eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243261#discussion_r1271570465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/moonfire-nvr/default.nix b/pkgs/misc/moonfire-nvr/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  meta = with lib; {
> +    description = "Moonfire NVR, a security camera network video recorder";
> +    homepage = "https://github.com/scottlamb/moonfire-nvr";
> +    changelog = "https://github.com/scottlamb/moonfire-nvr/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ gaelreyrol ];
> +    platforms = platforms.unix;
> +    mainProgram = "moonfire-nvr";

```suggestion
```
this defaults to pname

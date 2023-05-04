From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback: init at 0.19.1
Date: Thu, 04 May 2023 16:39:45 +0000
Message-ID: <228935.rc1185259380@nixpkgs.nixlore.dev>
In-Reply-To: <228935.patch.142ca91f3687@nixpkgs.nixlore.dev>
References: <228935@nixpkgs.nixlore.dev> <228935.patch.142ca91f3687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228935#discussion_r1185259380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayback/default.nix b/pkgs/tools/misc/wayback/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [ pkg-config libtool chromium ];
> +
> +  meta = with lib; {
> +    description = "An archiving tool with an IM-style interface";
> +    homepage = "https://docs.wabarc.eu.org";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ _2gn ];
> +

```suggestion
```

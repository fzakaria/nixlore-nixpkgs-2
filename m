From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueberzugpp: init at 2.8.0
Date: Mon, 08 May 2023 15:27:17 +0000
Message-ID: <230692.rc1187582782@nixpkgs.nixlore.dev>
In-Reply-To: <230692.patch.1c73603403c2@nixpkgs.nixlore.dev>
References: <230692@nixpkgs.nixlore.dev> <230692.patch.1c73603403c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230692#discussion_r1187582782
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ueberzugpp/default.nix b/pkgs/tools/graphics/ueberzugpp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ] ++ lib.optionals (!withX11) [
> +    "-DENABLE_X11=OFF"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Drop in replacement for ueberzug written in C++";
> +    homepage = "https://github.com/jstkdng/ueberzugpp";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

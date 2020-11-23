From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzone: init at 1.2.9
Date: Mon, 23 Nov 2020 15:47:08 +0000
Message-ID: <93917.rc528800889@nixpkgs.nixlore.dev>
In-Reply-To: <93917.patch.cf68af0245b2@nixpkgs.nixlore.dev>
References: <93917@nixpkgs.nixlore.dev> <93917.patch.cf68af0245b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93917#discussion_r528800889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/openzone/default.nix b/pkgs/data/themes/openzone/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Clean and sharp X11/Wayland cursor theme";
> +    homepage = "https://www.gnome-look.org/p/999999/";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.zaninime ];

```suggestion
    maintainers = with maintainers; [ zaninime ];
```

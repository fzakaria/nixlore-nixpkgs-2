From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: init at 1.0
Date: Tue, 29 Dec 2020 22:23:52 +0000
Message-ID: <107917.rc549872970@nixpkgs.nixlore.dev>
In-Reply-To: <107917.patch.06e80a5930a2@nixpkgs.nixlore.dev>
References: <107917@nixpkgs.nixlore.dev> <107917.patch.06e80a5930a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107917#discussion_r549872970
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ pkgconfig glib ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX="
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = with stdenv.lib; {
```

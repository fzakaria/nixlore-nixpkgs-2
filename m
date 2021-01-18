From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boops: init at 1.2.0
Date: Mon, 18 Jan 2021 19:19:09 +0000
Message-ID: <107063.rc559758590@nixpkgs.nixlore.dev>
In-Reply-To: <107063.patch.a82d40508197@nixpkgs.nixlore.dev>
References: <107063@nixpkgs.nixlore.dev> <107063.patch.a82d40508197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107063#discussion_r559758590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/boops/default.nix b/pkgs/applications/audio/boops/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    xorg.libX11 cairo lv2 libsndfile
> +  ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

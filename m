From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Sat, 23 Jan 2021 22:07:00 +0000
Message-ID: <101796.rc563205244@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.3e51cd164d21@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.3e51cd164d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r563205244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libticonv/default.nix b/pkgs/development/libraries/libticonv/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    glib
> +  ];
> +
> +  configureFlags = [
> +    "--enable-iconv"
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

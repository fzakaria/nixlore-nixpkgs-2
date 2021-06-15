From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Tue, 15 Jun 2021 01:34:00 +0000
Message-ID: <126569.rc651383533@nixpkgs.nixlore.dev>
In-Reply-To: <126569.patch.d68139154c08@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.patch.d68139154c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r651383533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/flowblade/default.nix b/pkgs/applications/video/flowblade/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mlt-bindings
> +    pygobject3
> +    dbus-python
> +    numpy
> +    pillow
> +  ]);
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```

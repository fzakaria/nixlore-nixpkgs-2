From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Wed, 15 Jul 2020 09:46:50 +0000
Message-ID: <91738.rc454928587@nixpkgs.nixlore.dev>
In-Reply-To: <91738.rc447292012@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.rc447292012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r454928587
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "0n9600s50zpx8kv89icrlxarm3633gnizg1sq1zpask8bbv2xnfd";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig go ];
> +  
> +  buildInputs = [ gnome3.glib gnome3.gtk libhandy ];
> +
> +  desktopFile = makeDesktopItem {

@skykanin I think @jtojnar meant:

```suggestion
  # No upstream desktop file yet: https://github.com/diamondburned/gtkcord3/issues/77
  desktopFile = makeDesktopItem {
```

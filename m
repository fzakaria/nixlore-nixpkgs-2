From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sun, 28 Feb 2021 09:56:37 +0000
Message-ID: <114628.rc584269629@nixpkgs.nixlore.dev>
In-Reply-To: <114628.rc584268249@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.rc584268249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r584269629
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      ./hello.com
> +      printf "test successful" > $out
> +    '';
> +  };
> +  meta = with lib; {
> +    homepage = "https://justine.lol/cosmopolitan/";
> +    description = "your build-once run-anywhere c library";
> +    platforms = platforms.all;

"It'll be nice to know that any normal PC program we write will "just work" on Raspberry Pi and Apple ARM. All we have to do embed an ARM build of the emulator above within our x86 executables, and have them morph and re-exec appropriately, similar to how Cosmopolitan is already doing doing with qemu-x86_64, except that this wouldn't need to be installed beforehand."  Sounds like it can happen. :crossed_fingers:

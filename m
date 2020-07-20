From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noisetorch: init at 0.5.1-beta
Date: Mon, 20 Jul 2020 15:35:41 +0000
Message-ID: <93480.rc457501278@nixpkgs.nixlore.dev>
In-Reply-To: <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
References: <93480@nixpkgs.nixlore.dev> <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93480#discussion_r457501278
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +     cp assets/icon/noisetorch.png $out/share/icons/hicolor/256x256/apps/
> +     mkdir -p $out/share/applications/
> +     cp assets/noisetorch.desktop $out/share/applications/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Virtual microphone device with noise supression for PulseAudio";
> +    homepage = https://github.com/lawl/NoiseTorch;

```suggestion
    homepage = "https://github.com/lawl/NoiseTorch";
```
Unquoted URLs are deprecated.

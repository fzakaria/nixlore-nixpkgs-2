From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stag-audio-tagger: init at 1.0.0
Date: Mon, 28 Aug 2023 06:31:42 +0000
Message-ID: <251863.rc1306968200@nixpkgs.nixlore.dev>
In-Reply-To: <251863.patch.9bbe79289da7@nixpkgs.nixlore.dev>
References: <251863@nixpkgs.nixlore.dev> <251863.patch.9bbe79289da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251863#discussion_r1306968200
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stag/default.nix b/pkgs/applications/audio/stag/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/bin
> +    mv stag $out/bin/stag
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Public domain utf8 curses based audio file tagger";
> +    homepage = "https://github.com/smabie/stag.git";

```suggestion
    homepage = "https://github.com/smabie/stag";
```

From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DelayArchitect: init at unstable-2022-01-16
Date: Sat, 05 Mar 2022 22:05:23 +0000
Message-ID: <162426.rc820152516@nixpkgs.nixlore.dev>
In-Reply-To: <162426.r901012776@nixpkgs.nixlore.dev>
References: <162426@nixpkgs.nixlore.dev> <162426.r901012776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162426#discussion_r820152516
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/DelayArchitect/default.nix b/pkgs/applications/audio/DelayArchitect/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp -r VST3/Delay\ Architect.vst3 $out/lib/vst3
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jpcima/DelayArchitect";
> +    description = "A visual, musical editor for delay effects";
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = platforms.linux;

Why can it not be built for more platforms? The project's readme even has links to the builds for other OSs.
```suggestion
    platforms = platforms.all;
```

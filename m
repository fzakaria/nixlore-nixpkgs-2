From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Thu, 18 May 2023 08:56:23 +0000
Message-ID: <232467.rc1197575911@nixpkgs.nixlore.dev>
In-Reply-To: <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev> <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#discussion_r1197575911
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 -t $out/share/fonts/truetype/ ttf/*.ttf
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Intel One Mono, an expressive monospaced font family that’s built with clarity, legibility, and the needs of developers in mind.";

You should remove the dot at the end.
```suggestion
    description = "Intel One Mono, an expressive monospaced font family that’s built with clarity, legibility, and the needs of developers in mind";
```

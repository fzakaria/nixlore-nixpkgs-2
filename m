From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: init at 0.1.158
Date: Sun, 20 Aug 2023 15:31:53 +0000
Message-ID: <249843.rc1299396019@nixpkgs.nixlore.dev>
In-Reply-To: <249843.rc1299392316@nixpkgs.nixlore.dev>
References: <249843@nixpkgs.nixlore.dev> <249843.rc1299392316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249843#discussion_r1299396019
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    homepage = "http://www.openutau.com/";
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      # deps
> +      binaryBytecode
> +      # some deps and worldline resampler
> +      binaryNativeCode
> +    ];

It's to be able to programmtically differentiate projects we package that use prebuilt artifacts rather than only using stuff built from source (and differentiate whether it's prebuilt bytecode (like for JVM or .NET) or native machine code)

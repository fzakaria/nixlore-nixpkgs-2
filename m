From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: init at 0.1.158
Date: Sun, 20 Aug 2023 15:03:46 +0000
Message-ID: <249843.rc1299392316@nixpkgs.nixlore.dev>
In-Reply-To: <249843.patch.8dd75828e405@nixpkgs.nixlore.dev>
References: <249843@nixpkgs.nixlore.dev> <249843.patch.8dd75828e405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249843#discussion_r1299392316
X-GitHub-Login: Janik-Haag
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

I didn't know this exists before just looking this up, so I cant really say a lot about it :see_no_evil:

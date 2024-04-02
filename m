From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Tue, 02 Apr 2024 11:35:09 +0000
Message-ID: <256946.rc1547691376@nixpkgs.nixlore.dev>
In-Reply-To: <256946.rc1547679227@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.rc1547679227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1547691376
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    [
> +      # Sets the proper search location for the `.so` files and the translations
> +      ./fix-paths.patch
> +    ]
> +    ++ lib.optionals (!textToSpeechSupport) [
> +      # Removes TTS support
> +      ./disable-tts.patch
> +    ];

That's totally fine, I was just nitpicking :)

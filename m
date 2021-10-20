From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Wed, 20 Oct 2021 20:56:00 +0000
Message-ID: <142368.rc733139316@nixpkgs.nixlore.dev>
In-Reply-To: <142368.patch.932c1bca7c0f@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev> <142368.patch.932c1bca7c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#discussion_r733139316
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/freedv/default.nix b/pkgs/applications/radio/freedv/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    lpcnetfreedv
> +    portaudio
> +    speexdsp
> +    hamlib
> +    wxGTK31-gtk3
> +  ];
> +
> +  cmakeFlags = [ "-DUSE_INTERNAL_CODEC2:BOOL=FALSE"

```suggestion
  cmakeFlags = [ 
    "-DUSE_INTERNAL_CODEC2:BOOL=FALSE"
```

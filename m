From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Sun, 09 Oct 2022 13:54:58 +0000
Message-ID: <194578.rc990792148@nixpkgs.nixlore.dev>
In-Reply-To: <194578.rc990626339@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev> <194578.rc990626339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#discussion_r990792148
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -46,19 +51,20 @@ let
> [...]
>      rev = version;
> -    sha256 = "sha256-OiSejQovSmhItrnrQlcVp9PCDRgAhuxTinSpXbH8bo0=";
> +    sha256 = "sha256-+4H1BjEgxqkAEvRyr2Tg3wXutnMvlYQEdT5jz644fMA=";
>      fetchSubmodules = true;
>    };
>  
>    patches = [
>      # Lets obs-browser build against CEF 90.1.0+

https://github.com/obsproject/obs-browser/blame/b6e0888084ab623f0a73e8cb7ee5dc341e56fda1/obs-browser-source.cpp#L227

The code-part patched is consistent since 3 years, obs still builds without but I think there was a need for it even I can explain/have a scenario to test it. How should we handle this?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webrtc-audio-processing: 0.3.1 -> 1.0
Date: Sun, 07 Feb 2021 16:07:29 +0000
Message-ID: <112293.rc571639724@nixpkgs.nixlore.dev>
In-Reply-To: <112293.patch.32c193e19565@nixpkgs.nixlore.dev>
References: <112293@nixpkgs.nixlore.dev> <112293.patch.32c193e19565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112293#discussion_r571639724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0dwxg54pv6ihphbia0iw65r64whd7v8nm4wwhcz219642cgpv54y";
>    };
>  
> +  cmakeFlags = "-DBUILD_SHARED_LIBS=ON";

```suggestion
  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
```

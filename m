From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: enable swift support
Date: Mon, 06 Feb 2023 14:46:49 +0000
Message-ID: <214944.rc1097477941@nixpkgs.nixlore.dev>
In-Reply-To: <214944.rc1097467333@nixpkgs.nixlore.dev>
References: <214944@nixpkgs.nixlore.dev> <214944.rc1097467333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214944#discussion_r1097477941
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -1,7 +1,7 @@
>  { frameworks, libs, libobjc, libnetwork }: with frameworks; with libs;
>  {
>    AGL                              = { inherit Carbon OpenGL; };
> -  AVFoundation                     = { inherit ApplicationServices AVFCapture AVFCore CoreGraphics simd UniformTypeIdentifiers; };
> +  AVFoundation                     = { inherit ApplicationServices AVFCapture AVFCore CoreGraphics CoreMedia simd UniformTypeIdentifiers; };

And I think #204979 does it better.
